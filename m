From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: 1.8.5 -> 1.9.2
Date: Tue, 26 Oct 2021 13:19:09 +0000
Message-ID: <134609.c951931148@nixpkgs.nixlore.dev>
In-Reply-To: <134609@nixpkgs.nixlore.dev>
References: <134609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134609#issuecomment-951931148
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had to investigate `spdlog` for something I was building, and was able to update to 1.9.2. I used the `propagatedBuildInputs = [fmt_8];` approach, but the other thing I did was follow the advice given [here](https://github.com/gabime/spdlog/issues/2076#issuecomment-907594809): if we are not including the bundled `fmt`, then making every user have to define `SPDLOG_FMT_EXTERNAL` as a CXXFLAG is a pain. So I added this,

```nix
postPatch = ''
    substituteInPlace include/spdlog/fmt/fmt.h --replace \
        "#if !defined(SPDLOG_FMT_EXTERNAL)" \
        "#if 0 // !defined(SPDLOG_FMT_EXTERNAL)"
'';
```

which, as far as I've seen thus far, gets everything going smoothly.
