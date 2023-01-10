From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Tue, 10 Jan 2023 17:11:44 +0000
Message-ID: <208614.c1377586325@nixpkgs.nixlore.dev>
In-Reply-To: <208614@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#issuecomment-1377586325
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Good catch, thanks.
> > `grub2.passthru.tests.nixos-install-grub-uefi-spec` still failing on my end, it works if I disable the build of the NixOS documentation:
> > ```diff
> > diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> > index 300f6602789..258411305b1 100644
> > --- a/nixos/tests/installer.nix
> > +++ b/nixos/tests/installer.nix
> > @@ -452,6 +452,7 @@ let
> >      extraConfig = ''
> >        environment.systemPackages = [ pkgs.grub2 ];
> >        boot.loader.grub.configurationName = "Home";
> > +      documentation.nixos.enable = false;
> >        specialisation.work.configuration = {
> >          boot.loader.grub.configurationName = lib.mkForce "Work";
> >  
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > Is this good enough for what we are trying to test?
> 
> did you forget to pull the fix because when you force pushed you removed my fix

Nope I tested with your fix and I was still OOM. With `documentation.nixos.enable = false;` I did not encountered the issue and the test was succeeding on the OfBorg run.
