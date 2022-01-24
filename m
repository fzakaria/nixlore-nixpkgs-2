From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot send mail
Date: Mon, 24 Jan 2022 14:13:46 +0000
Message-ID: <156480.c1020143667@nixpkgs.nixlore.dev>
In-Reply-To: <156480@nixpkgs.nixlore.dev>
References: <156480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156480#issuecomment-1020143667
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. As you gathered, the sendmail functionality on Unix systems needs calling SUID/SGID binaries which is prohibited by settings `NoNewPrivileges`. I'm not sure if we should relax our default systemd service hardening for fail2ban or add an option in the fail2ban module for this use case.

Either way, you could also use an MUA like msmtp that would connect to your MTA via TCP and communicate with SMTP. This is of course no perfect solution and might require some configuration on your MTA (setting localhost as trusted sender or add an account with credentials for fail2ban).
