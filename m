From: "monokrome" <monokrome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: package should not set permissions
Date: Sat, 27 Nov 2021 04:14:16 +0000
Message-ID: <147239.c980498695@nixpkgs.nixlore.dev>
In-Reply-To: <147239@nixpkgs.nixlore.dev>
References: <147239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147239#issuecomment-980498695
X-GitHub-Login: monokrome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Here's my config, albeit I think I explained the situation clearly enough previously:

```nix
    transmission = {
      enable = true;

      settings = {
        rpc-bind-address = "127.0.0.1";
        rpc-port = 9091;
        rpc-whitelist = "127.0.0.1";

        download-dir = "/mnt/storage/Multimedia/.t/done";

        incomplete-dir = "/mnt/storage/Multimedia/.t/working";
        incomplete-dir-enabled = true;

        watch-dir = "/mnt/storage/Downloads/Torrents";
        watch-dir-enabled = true;
      };
    };
```

@ju1m I didn't catch all of that, but am I right that the proposed fix would simply stop this from setting permissions unless verbosely asked for?
