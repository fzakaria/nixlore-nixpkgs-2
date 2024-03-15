From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Fri, 15 Mar 2024 22:30:09 +0000
Message-ID: <232458.c2000585725@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-2000585725
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @graham33 , since you fixed Qt issues in cudatoolkit, wondering if you have an idea here?
> 
> It seems like somehow the Qt plugin search path is not set correctly by `wrapQtAppsHook`.

Yes, my fix in #271923 was for the monolithic `cudaPackages.cudatoolkit`, not for the separate `cudaPackages.nsight_systems` redist package with this issue is about, sorry for the confusion! It should be possible to use the same fix for `cudaPackages.nsight_systems`, I'll see if I can give that a try. I can confirm that `nsys-ui` still works for me from `cudaPackages.cudatoolkit` on master, so that's probably a workaround in the interim.
