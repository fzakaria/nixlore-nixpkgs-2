From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot send mail
Date: Sun, 02 Jun 2024 04:04:10 +0000
Message-ID: <156480.c2143688013@nixpkgs.nixlore.dev>
In-Reply-To: <156480@nixpkgs.nixlore.dev>
References: <156480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156480#issuecomment-2143688013
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While solving the same problem on my system I observed the following differences:

 - it was required to set `CapabilityBoundingSet = [ "CAP_DAC_OVERRIDE" ];`

Additionally I noticed that  `ProtectSystem` could be left unchanged by adding `ReadWritePaths = [ "/var/lib/postfix/queue/maildrop" ];`.
