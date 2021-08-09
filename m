From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Mon, 09 Aug 2021 15:31:23 +0000
Message-ID: <113303.c895322385@nixpkgs.nixlore.dev>
In-Reply-To: <113303@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#issuecomment-895322385
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I've confirmed smartmontools now builds on macOS. I believe there are still benefits in dropping the mailutils dependency though, because it significantly reduces package closure size. With the current `master` branch, the package closure size for smartmontools is 215.2MB. By applying this PR, it goes down to 5.6M. This can be achieved without feature loss because the `smartd` NixOS module handles email notifications without mailutils. It's not too big a deal now that smartmontools builds on macOS, but the savings are probably worth noting.
