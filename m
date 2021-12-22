From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question on systemd IPAccounting=yes & IPAddressDeny=any
Date: Wed, 22 Dec 2021 15:57:00 +0000
Message-ID: <151770.c999684348@nixpkgs.nixlore.dev>
In-Reply-To: <151770@nixpkgs.nixlore.dev>
References: <151770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151770#issuecomment-999684348
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd implements IPAddress{Allow,Deny} with seccomp filters set on the processes it starts, not at the namespace level. entering the namespace won't give you those filters, so you can still ping. if you were to exec a child of the daemon process you'd get the filter and traffic would be blocked.
