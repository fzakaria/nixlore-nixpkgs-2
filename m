From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add optional support for XOAUTH2 authentication method
Date: Sun, 04 Jun 2023 06:58:56 +0000
Message-ID: <235148.c1575432154@nixpkgs.nixlore.dev>
In-Reply-To: <235148@nixpkgs.nixlore.dev>
References: <235148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235148#issuecomment-1575432154
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! After this PR, when synchronizing mails with `mbsync -a` I get 
```
IMAP command 'AUTHENTICATE XOAUTH2 SOMEHASH=' returned an error: NO [AUTHENTICATIONFAILED] Invalid credentials (Failure)
```
I have been and I am using an application password. Is there a tutorial or more extensive information available about how to set up xoauth2 with mbsync? Thank you!

EDIT: Deactivating XOAUTH2 by using
```
  pkgs.isync.override { withCyrusSaslXoauth2 = false; };
```
fixes the authentication issue, but of course also deactivates XOAUTH2.
