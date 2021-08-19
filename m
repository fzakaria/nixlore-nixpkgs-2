From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Thu, 19 Aug 2021 14:43:14 +0000
Message-ID: <100419.c901974960@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-901974960
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right about the group being created by the opensmtpd module, and your changes to the derivation should now be correct! As for the setgid issue, the solution is not to chown inside the derivation build (which cannot happen anyway as all the files will be reset to be owned by root:root, and be setuid/setgid-less at the end of the build, for build sandboxing reasons). The solution would be to add another paragraph similar to the one here to the opensmtpd module, but replacing `smtpctl` with `makemap`:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/opensmtpd.nix#L105-L109
