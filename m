From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: warning: Setting locale failed after migration to nixos-22.11 channel
Date: Thu, 05 Jan 2023 07:44:34 +0000
Message-ID: <208080.c1371880499@nixpkgs.nixlore.dev>
In-Reply-To: <208080@nixpkgs.nixlore.dev>
References: <208080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208080#issuecomment-1371880499
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`LC_TIME = "nb_NO.UTF-8"` was because I set Norwegian in the regional settings of my non-root user (which modifies `~/.config/plasma-localerc `).

Now I have the following more advanced settings which were also set with plasma UI (not declaratively).

```console
$ cat ~/.config/plasma-localerc 
[Formats]
LANG=en_US.UTF-8
LC_ADDRESS=nb_NO.UTF-8
LC_MEASUREMENT=nb_NO.UTF-8
LC_MONETARY=nb_NO.UTF-8
LC_NAME=nb_NO.UTF-8
LC_NUMERIC=nb_NO.UTF-8
LC_PAGE=nb_NO.UTF-8
LC_TELEPHONE=nb_NO.UTF-8
LC_TIME=en_GB.UTF-8
useDetailed=true
```

And I made the problem disappear by adding this in `/etc/nixos/configuration.nix`:

```nix
i18n = {
  defaultLocale = "en_US.UTF-8";
  supportedLocales = [
    "C.UTF-8/UTF-8"
    "en_US.UTF-8/UTF-8"
    "en_GB.UTF-8/UTF-8"
    "nb_NO.UTF-8/UTF-8"
  ];
};
```

Perhaps there is a way to configure my user regional settings in a declarative way that would be taken into account so that I do not have to explicitly specify `i18n.supportedLocales`.
