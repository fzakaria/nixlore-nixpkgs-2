From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC ffmpeg fails when called by jellyfin but works as user
Date: Sat, 16 Oct 2021 20:21:21 +0000
Message-ID: <141298.c945002249@nixpkgs.nixlore.dev>
In-Reply-To: <141298@nixpkgs.nixlore.dev>
References: <141298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141298#issuecomment-945002249
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Presumably due to aggressive `systemd` sandboxing.
> 
> ping @nyanloutre @minijackson

I would believe that is the case. I am experiencing the same with VAAPI / Intel QuickSync. I would assume that at least access to `/dev/dri/renderD128` is required for VAAPI. However, I did not investigate further, simply ripping out *all* hardening options works for me now.
