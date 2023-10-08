From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Sun, 08 Oct 2023 21:24:43 +0000
Message-ID: <258328.c1752165826@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1752165826
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You shouldn't `throw` unless there is no alternative in the new packaging scheme, I think?
> 
> So, you'd do:
> 
> ```nix
> {
>   hipcc = rocmPackages.hipcc;
> }
> ```
> 
> But if something is now gone, or the replacement is meaningfully different, then you'd throw:
> 
> ```nix
> {
>   hip-amd = throw "... in favor of 'rocmPackages.clr'";
> }
> ```

``hipcc`` in this case can mean ``rocmPackages.hipcc``, ``rocmPackages_5.hipcc``, or in the future ``rocmPackages_6.hipcc``.
The reason I chose to ``throw`` was because of that, since someone using ``hipcc`` now at ``rocmPackages_5`` may experience problems later if there's a significant change in ``rocmPackages_6``.
If you still think it should be changed directly I will, but I don't think it's a good idea long-term.
Basically, we need to ensure people change to the new scheme instead.
