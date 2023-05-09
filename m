From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 09 May 2023 09:06:35 +0000
Message-ID: <205954.c1539743196@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1539743196
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everyone this is ready now!!

* Removed `insync-v3` from top-level, with only `insync`  superseding it.
* insync: 3.3.5.40925 -> 3.8.5.50499
    - Simplified packaging process:
      - Use as much vendor provided binaries as possible.
      - Only replace glibc with system provided ones (2.36+ required, hence
        nixos 22.11 is out).
      - Use buildFHSEnv to create FHS environment to run insync in.
    - Known bug(s):
      1) Currently the system try icon does not render correctly.
      2) libqtvirtualkeyboardplugin does not have necessary Qt library shipped from vendor.
