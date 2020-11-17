From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-client-glib-usb-helper: Error setting facl: Operation not permitted
Date: Tue, 17 Nov 2020 12:43:21 +0000
Message-ID: <103981.c728903043@nixpkgs.nixlore.dev>
In-Reply-To: <103981@nixpkgs.nixlore.dev>
References: <103981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103981#issuecomment-728903043
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it shouldn't need setuid, the fowner capability [as set by the module](https://github.com/NixOS/nixpkgs/pull/97826/files#diff-47f4417b57b1d8a86d2588e3101694c353969055d71a7c3d1415f7c36261bc87R19) should be enough… Is it set correctly on your system? Check using `getcap /run/wrappers/bin/spice-client-glib-usb-acl-helper`.
