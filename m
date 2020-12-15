From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: add option for OptiX
Date: Tue, 15 Dec 2020 16:47:16 +0000
Message-ID: <106888.r552658894@nixpkgs.nixlore.dev>
In-Reply-To: <106888@nixpkgs.nixlore.dev>
References: <106888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106888#pullrequestreview-552658894
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the headers pulled when `optixSupport = true` are not free. I think we should update the `blender.meta.license` field to indicate that.
Perhaps something like
```nix
meta = {
  # skip
  license = with licenses; [ gpl2Plus ] ++ optional optixSupport unfree;
}
```
