From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Tue, 18 Jun 2024 12:02:40 +0000
Message-ID: <214195.rc1644350120@nixpkgs.nixlore.dev>
In-Reply-To: <214195.rc1644268091@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.rc1644268091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1644350120
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-systemview/package.nix b/pkgs/by-name/se/segger-systemview/package.nix
> @@ -0,0 +1,188 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, autoPatchelfHook
> +, segger-jlink
> +, config
> +, acceptLicense ? config.segger-systemview.acceptLicense or false

I agree with you that it's not ideal. I would really like to find an alternative solution if possible.

I was going to make a long comment about this, but I realise that it is only valid for j-link. Systemview seems to have a more standard proprietary license, requiring you to agree before you use the software, not before you download. Let's set `meta.license = licenses.unfree` on this one.

---

The original problem was that we click an "accept license" button for the user when we download j-link, with a data field in a POST request. This license states that the user needs to accept it before even being allowed to download the software. This is different from many other proprietary programs, where the download is irrelevant, but you have to accept the license before you use it.

We cannot click this button for the user if we are not absolutely sure that they have accepted the license, because we would be the ones breaking the license in place of the user. Setting a custom license on the package is not a guarantee that the user has actually accepted it. For other software, when the user has downloaded the software and choose not to read the license, then that's not really our problem. We have not checked any boxes, nor accepted anything by downloading the binary. But for j-link, this is our problem.

At least this was the original reasoning, but I'd be happy to do an 180 if it turns out we can either do this in a smarter way, or if it turns out that the license does not hold these implications.
