From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: Make every option optional
Date: Sat, 26 Dec 2020 23:46:49 +0000
Message-ID: <107676.c751407821@nixpkgs.nixlore.dev>
In-Reply-To: <107676@nixpkgs.nixlore.dev>
References: <107676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107676#issuecomment-751407821
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I don't think this is the best solution. Something better would be to have separate sections for each type of input class in `libinput` (like described in https://github.com/NixOS/nixpkgs/issues/75007), so we could have something like:

```nix

{
  xserver.libinput.touchpad = {
    naturallScrolling = true;
  };
  xserver.libinput.mouse = {
    accelProfile = "flat";
  };
}
```

If someone things that the above is a good idea, I can give it a try too.
