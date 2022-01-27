From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Thu, 27 Jan 2022 22:40:28 +0000
Message-ID: <154261.rc794061042@nixpkgs.nixlore.dev>
In-Reply-To: <154261.patch.fc6648afed3a@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev> <154261.patch.fc6648afed3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#discussion_r794061042
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maubot/default.nix b/pkgs/tools/networking/maubot/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    sha256 = "1ywvrvvq36f1bh4hl9xamj09249px0v4f0v99bgwpr7vpsxrjyhw";
> +  };
> +
> +  # add entry point
> +  patches = fetchpatch {
> +    url = "https://patch-diff.githubusercontent.com/raw/maubot/maubot/pull/146.patch";
> +    sha256 = "0yn5357z346qzy5v5g124mgiah1xsi9yyfq42zg028c8paiw8s8x";
> +  };

```suggestion
  patches = [
    (fetchpatch {
      url = "https://patch-diff.githubusercontent.com/raw/maubot/maubot/pull/146.patch";
      sha256 = "0yn5357z346qzy5v5g124mgiah1xsi9yyfq42zg028c8paiw8s8x";
    })
  ];
```

`patches` is usually list, very odd that this is supposed to work.
