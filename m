From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nats-server: add patch for CVE-2022-24450
Date: Thu, 17 Feb 2022 23:39:03 +0000
Message-ID: <160521.patch.f683a0bb6897@nixpkgs.nixlore.dev>
In-Reply-To: <160521@nixpkgs.nixlore.dev>
References: <160521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160521/commits/f683a0bb68970d81f05c5eb548c2bfa7eb19105a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nats-server/2.6.0-CVE-2022-24450.patch    | 156 ++++++++++++++++++
 pkgs/servers/nats-server/default.nix          |   4 +
 2 files changed, 160 insertions(+)
 create mode 100644 pkgs/servers/nats-server/2.6.0-CVE-2022-24450.patch

diff --git a/pkgs/servers/nats-server/2.6.0-CVE-2022-24450.patch b/pkgs/servers/nats-server/2.6.0-CVE-2022-24450.patch
new file mode 100644
index 000000000000..9723d562b8e3
--- /dev/null
+++ b/pkgs/servers/nats-server/2.6.0-CVE-2022-24450.patch
@@ -0,0 +1,156 @@
+Based on upstream https://github.com/nats-io/nats-server/commit/a0a2e32185e62e3f4176e5391c71d4b6f4d1301f
+with minor adaptations to apply to 2.6.0 and test changes omitted
+as we don't currently run them
+
+diff --git a/server/client.go b/server/client.go
+index 57f0d589..f13de9a8 100644
+--- a/server/client.go
++++ b/server/client.go
+@@ -1,4 +1,4 @@
+-// Copyright 2012-2021 The NATS Authors
++// Copyright 2012-2022 The NATS Authors
+ // Licensed under the Apache License, Version 2.0 (the "License");
+ // you may not use this file except in compliance with the License.
+ // You may obtain a copy of the License at
+@@ -1777,35 +1777,15 @@ func (c *client) processConnect(arg []byte) error {
+ 			return ErrAuthentication
+ 		}
+ 
+-		// Check for Account designation, this section should be only used when there is not a jwt.
+-		if account != _EMPTY_ {
+-			var acc *Account
+-			var wasNew bool
+-			var err error
+-			if !srv.NewAccountsAllowed() {
+-				acc, err = srv.LookupAccount(account)
+-				if err != nil {
+-					c.Errorf(err.Error())
+-					c.sendErr(ErrMissingAccount.Error())
+-					return err
+-				} else if accountNew && acc != nil {
+-					c.sendErrAndErr(ErrAccountExists.Error())
+-					return ErrAccountExists
+-				}
+-			} else {
+-				// We can create this one on the fly.
+-				acc, wasNew = srv.LookupOrRegisterAccount(account)
+-				if accountNew && !wasNew {
+-					c.sendErrAndErr(ErrAccountExists.Error())
+-					return ErrAccountExists
+-				}
+-			}
+-			// If we are here we can register ourselves with the new account.
+-			if err := c.registerWithAccount(acc); err != nil {
+-				c.reportErrRegisterAccount(acc, err)
+-				return ErrBadAccount
+-			}
+-		} else if c.acc == nil {
++		// Check for Account designation, we used to have this as an optional feature for dynamic
++		// sandbox environments. Now its considered an error.
++		if accountNew || account != _EMPTY_ {
++			c.authViolation()
++			return ErrAuthentication
++		}
++
++		// If no account designation.
++		if c.acc == nil {
+ 			// By default register with the global account.
+ 			c.registerWithAccount(srv.globalAccount())
+ 		}
+diff --git a/server/events.go b/server/events.go
+index 980e20ee..33498821 100644
+--- a/server/events.go
++++ b/server/events.go
+@@ -1550,7 +1550,7 @@ func (s *Server) sendLeafNodeConnect(a *Account) {
+ func (s *Server) sendLeafNodeConnectMsg(accName string) {
+ 	subj := fmt.Sprintf(leafNodeConnectEventSubj, accName)
+ 	m := accNumConnsReq{Account: accName}
+-	s.sendInternalMsg(subj, "", &m.Server, &m)
++	s.sendInternalMsg(subj, _EMPTY_, &m.Server, &m)
+ }
+ 
+ // sendAccConnsUpdate is called to send out our information on the
+diff --git a/server/jwt.go b/server/jwt.go
+index e7a5babb..5ab89791 100644
+--- a/server/jwt.go
++++ b/server/jwt.go
+@@ -1,4 +1,4 @@
+-// Copyright 2018-2019 The NATS Authors
++// Copyright 2018-2022 The NATS Authors
+ // Licensed under the Apache License, Version 2.0 (the "License");
+ // you may not use this file except in compliance with the License.
+ // You may obtain a copy of the License at
+@@ -70,9 +70,6 @@ func validateTrustedOperators(o *Options) error {
+ 	if len(o.TrustedOperators) == 0 {
+ 		return nil
+ 	}
+-	if o.AllowNewAccounts {
+-		return fmt.Errorf("operators do not allow dynamic creation of new accounts")
+-	}
+ 	if o.AccountResolver == nil {
+ 		return fmt.Errorf("operators require an account resolver to be configured")
+ 	}
+diff --git a/server/opts.go b/server/opts.go
+index 4b0d701f..78fdf307 100644
+--- a/server/opts.go
++++ b/server/opts.go
+@@ -202,7 +202,6 @@ type Options struct {
+ 	NoAuthUser            string        `json:"-"`
+ 	SystemAccount         string        `json:"-"`
+ 	NoSystemAccount       bool          `json:"-"`
+-	AllowNewAccounts      bool          `json:"-"`
+ 	Username              string        `json:"-"`
+ 	Password              string        `json:"-"`
+ 	Authorization         string        `json:"-"`
+diff --git a/server/route.go b/server/route.go
+index a3b76ea2..0cc8762a 100644
+--- a/server/route.go
++++ b/server/route.go
+@@ -1035,20 +1035,17 @@ func (c *client) processRemoteSub(argo []byte, hasOrigin bool) (err error) {
+ 		acc = v.(*Account)
+ 	}
+ 	if acc == nil {
+-		expire := false
+ 		isNew := false
+-		if !srv.NewAccountsAllowed() {
+-			// if the option of retrieving accounts later exists, create an expired one.
+-			// When a client comes along, expiration will prevent it from being used,
+-			// cause a fetch and update the account to what is should be.
+-			if staticResolver {
+-				c.Errorf("Unknown account %q for remote subject %q", accountName, sub.subject)
+-				return
+-			}
+-			c.Debugf("Unknown account %q for remote subject %q", accountName, sub.subject)
+-			expire = true
++		// if the option of retrieving accounts later exists, create an expired one.
++		// When a client comes along, expiration will prevent it from being used,
++		// cause a fetch and update the account to what is should be.
++		if staticResolver {
++			c.Errorf("Unknown account %q for remote subject %q", accountName, sub.subject)
++			return
+ 		}
+-		if acc, isNew = srv.LookupOrRegisterAccount(accountName); isNew && expire {
++		c.Debugf("Unknown account %q for remote subject %q", accountName, sub.subject)
++
++		if acc, isNew = srv.LookupOrRegisterAccount(accountName); isNew {
+ 			acc.mu.Lock()
+ 			acc.expired = true
+ 			acc.incomplete = true
+diff --git a/server/server.go b/server/server.go
+index 51df6842..a79e494f 100644
+--- a/server/server.go
++++ b/server/server.go
+@@ -1022,13 +1022,6 @@ func (s *Server) logPid() error {
+ 	return ioutil.WriteFile(s.getOpts().PidFile, []byte(pidStr), 0660)
+ }
+ 
+-// NewAccountsAllowed returns whether or not new accounts can be created on the fly.
+-func (s *Server) NewAccountsAllowed() bool {
+-	s.mu.Lock()
+-	defer s.mu.Unlock()
+-	return s.opts.AllowNewAccounts
+-}
+-
+ // numReservedAccounts will return the number of reserved accounts configured in the server.
+ // Currently this is 1, one for the global default account.
+ func (s *Server) numReservedAccounts() int {
diff --git a/pkgs/servers/nats-server/default.nix b/pkgs/servers/nats-server/default.nix
index 2654ea43e7da..2ed93ccce0d9 100644
--- a/pkgs/servers/nats-server/default.nix
+++ b/pkgs/servers/nats-server/default.nix
@@ -15,6 +15,10 @@ buildGoPackage rec {
     sha256 = "sha256-DggzXYPyu0dQ40L98VzxgN9S/35vLJJow9UjDtMz9rY=";
   };
 
+  patches = [
+    ./2.6.0-CVE-2022-24450.patch
+  ];
+
   meta = {
     description = "High-Performance server for NATS";
     license = licenses.asl20;
