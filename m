From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 12:27:55 +0000
Message-ID: <239389.c1625342928@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1625342928
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this is getting even more confusing. No matter what SDDM_INITIAL_VT is set to, we end up with a getty on tty1, SDDM on tty2 and the session on tty3, which means the conflict with the getty never actually matters. I think we might be OK to just remove it and let logind handle the VT allocations?
