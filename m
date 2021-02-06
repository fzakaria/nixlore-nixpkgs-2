From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Sat, 06 Feb 2021 14:04:31 +0000
Message-ID: <110365.c774482609@nixpkgs.nixlore.dev>
In-Reply-To: <110365@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-774482609
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rebased onto master and incorporated @rnhmjoj’s suggestions.

Thanks

> it seems like any solution requires at least some new code. 

Yes, I came to the same conclusion, unfortunately.

> using that mechanism to load plugins from a configuration file outside
> of vapoursynth’s store path would also require adding quite a bit of
> new code (at least from my understanding, please correct me if I’m
> mistaken).

No, you're right: mine wasn't a good idea afterwall :)

Both yours and @tadeokondrak's solutions look good to me, I don't have a
strong preference for either one.

On 05-02-21, Simon Bruder wrote:
> I rebased onto master and incorporated @rnhmjoj’s suggestions.
> 
> I looked into @tadeokondrak’s attempt again. `vspipe` in the vapoursynth package isn’t wrapped, but when manually passing `LD_LIBRARY_PATH`, it works. With that, mpv and plain python scripts that import vapoursynth also work.
> 
> I agree that using a preload is complex, but given vapoursynth’s limited ability to load plugins from dynamic locations, it seems like any solution requires at least some new code.  
> It is relatively easy to patch vapoursynth to use a static configuration file in `$out`, but if I understand it correctly, that would require recompiling vapoursynth every time the plugins change. Since vapoursynth uses a hardcoded path to the configuration file (https://github.com/vapoursynth/vapoursynth/blob/d2f6cb0294e725605e8d86596172f3e638de7435/src/core/vscore.cpp#L1339-L1352), using that mechanism to load plugins from a configuration file outside of vapoursynth’s store path would also require adding quite a bit of new code (at least from my understanding, please correct me if I’m mistaken).
> 
> -- 
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-774302594
