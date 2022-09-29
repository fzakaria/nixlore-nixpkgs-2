From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Thu, 29 Sep 2022 17:38:36 +0000
Message-ID: <188322.c1262598505@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1262598505
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only occurance I had of this is when i updated yabai from 4.0.2 -> 4.0.4, where uninstalling SA and reinstalling it again fixed the issue. Procedure looked like this, without any restarts:

* `yabai --uninstall-sa`
* `yabai --install-sa` 
   this will error out but install the `mach_loader` binary.
* `yabai-load-sa`

If that doesn't work I'm not quite sure what the problem is, we would need to dig through the source code. It might be attempting to write to the nix store or something? I cant think of many other things that would break this.

Unfortunately even if we find the cause of this upstream and are able to fix it, we'd need to wait until that's included in a release.  I'm not entirely sure if that is a blocker for this PR, what do you think @SuperSandro2000?
