From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: sensible test timeouts
Date: Thu, 18 May 2023 21:07:03 +0000
Message-ID: <216658.c1553646163@nixpkgs.nixlore.dev>
In-Reply-To: <216658@nixpkgs.nixlore.dev>
References: <216658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216658#issuecomment-1553646163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mentioned on chat but for reference, this is problematic as apparently hydra will apply the limit from the top-level step in the job to **all** steps performed for that job.

I can confirm this behavior and experienced it myself.

A potential fix would be to increase the timeout on the job itself, so that it is bigger than the possible individual steps combined.
