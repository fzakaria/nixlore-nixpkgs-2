From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add notes on additional drivers or firmware
Date: Tue, 12 Apr 2022 10:25:15 +0000
Message-ID: <168306.rc848271603@nixpkgs.nixlore.dev>
In-Reply-To: <168306.rc847686844@nixpkgs.nixlore.dev>
References: <168306@nixpkgs.nixlore.dev> <168306.rc847686844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168306#discussion_r848271603
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/building-nixos.chapter.md b/nixos/doc/manual/development/building-nixos.chapter.md
> @@ -30,6 +30,37 @@ To check the content of an ISO image, mount it like so:
> [...]
>  
> +## Notes on additional drivers or firmware {#sec-building-image-drivers}
> +
> +If you need additional (non-distributable) drivers or firmware in the
> +installer, might want to need to extend these configurations.
> +
> +For example, to build the GNOME graphical installer ISO, but with support for
> +certain WiFi adapters present in some MacBooks, you can create the following

The goal for this PR was mostly to document how to build an installer with some custom bits, yes - and using the macbook one as an example.

I explicitly didn't want to introduce this one profile. I'd be much more open to integrating nixos-hardware.

This has already been tried once, but reverted - see https://github.com/NixOS/nixpkgs/pull/91160#issuecomment-646987448 for details.

Maybe the RFC that has been opened as a followup should be resurrected: https://github.com/NixOS/rfcs/pull/70.

IMHO, shipping these profiles in nixpkgs would be a huge UX benefit, and people would have plenty of examples for various types of hardware to take inspiration from :-)
