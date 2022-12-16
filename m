From: "reimundklain" <reimundklain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin-sipe: fix compile issue
Date: Fri, 16 Dec 2022 23:38:52 +0000
Message-ID: <206428.c1355827661@nixpkgs.nixlore.dev>
In-Reply-To: <206428@nixpkgs.nixlore.dev>
References: <206428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206428#issuecomment-1355827661
X-GitHub-Login: reimundklain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but I'm not sure why we would want to disable dbus. I compared nix log for 22.05 with log from nix-build -A pipe-sipe on 22.11 the difference which leads to the current compiler error is related to dbus dependency. And because there was no explanation why we now need dbus for pidgin-sipe 22.11 I disabled it.

Sure a more deeper investigation would be to check why the include doesn't work but for now it compiles and works again as before and I don't know if somebody else desperately looks for dbus support on this package.

nix log 22.05 
`...
checking if Kerberos 5 is available... no
checking for DBUS... no
checking for GLIB... yes
...
`
