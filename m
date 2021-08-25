From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: login not saved
Date: Wed, 25 Aug 2021 21:40:08 +0000
Message-ID: <115383.c905895069@nixpkgs.nixlore.dev>
In-Reply-To: <115383@nixpkgs.nixlore.dev>
References: <115383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115383#issuecomment-905895069
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer this doesn't seem to be fixed as per previous comments. I have similar issue with version 3.3.1 currently present in nixos-unstable.  Funnily enough Nextcloud client actually creates the proper entry in the keychain when going through the login flow.

The flow currently fails because of some probably unrelated issues (I see `"Error transferring https://my.nextcloud.server/login/v2/poll - server replied: Not Found"` if it is of any consequence here) but during the flow the entry is created in the keychain. When I update the password manually to an existing token, Nextcloud apparently completely igores it and goes directly to the login flow again.

I see this in the log:
```
[ info nextcloud.sync.credentials.webflow ]:	Fetch from keychain!
[ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
[ warning nextcloud.sync.credentials.keychainchunk ]:	Unable to read "user@nextcloud.server_clientCertificatePEM:https://my.nextcloud.server/:0" chunk "0" "Entry not found"
[ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
[ warning nextcloud.sync.credentials.keychainchunk ]:	Unable to read "user@nextcloud.server_clientKeyPEM:https://my.nextcloud.server/:0" chunk "0" "Entry not found"
[ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
[ warning nextcloud.sync.credentials.keychainchunk ]:	Unable to read "user@nextcloud.server_clientCaCertificatePEM0:https://my.nextcloud.server/:0" chunk "0" "Entry not found"
[ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
[ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
[ warning nextcloud.sync.credentials.keychainchunk ]:	Unable to read "user@nextcloud.server_clientCertificatePEM:https://my.nextcloud.server/" chunk "0" "Entry not found"
[ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
[ warning nextcloud.sync.credentials.keychainchunk ]:	Unable to read "user@nextcloud.server_clientKeyPEM:https://my.nextcloud.server/" chunk "0" "Entry not found"
[ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
[ warning nextcloud.sync.credentials.keychainchunk ]:	Unable to read "user@nextcloud.server_clientCaCertificatePEM0:https://my.nextcloud.server/" chunk "0" "Entry not found"
[ debug default ]	[ unknown ]:	static bool LibSecretKeyring::findPassword(const QString&, const QString&, QKeychain::JobPrivate*)
```

Note that it looks for the key `user@nextcloud.server_clientCaCertificatePEM*` but the actual entry in the keychain is called ` user@nextcloud.server_app-password`. Not sure if this is NixOS-related issue or upstream, though.
