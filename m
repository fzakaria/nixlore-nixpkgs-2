From: "materusPL" <materusPL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 29.0.2 -> 29.1.0
Date: Mon, 22 May 2023 12:56:10 +0000
Message-ID: <229700.c1557171017@nixpkgs.nixlore.dev>
In-Reply-To: <229700@nixpkgs.nixlore.dev>
References: <229700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229700#issuecomment-1557171017
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed this CMAKE option and added  ` --prefix LD_LIBRARY_PATH : "$out/lib"` to `qtWrapperArgs`
It seems to work fine for 29.0.2 but when trying to run 29.1.1 there is another error when trying to run obs.
```
error: Service 'rtmp_common' not found
error: Failed to initialize service
```

edit: turned out `./Provide-runtime-plugin-destination-as-relative-path.patch` didn't work due to cmake file changes.
Path was broken so rtmp_common wasn't loading. I don't know cmake much so made patch for C file. https://github.com/materusPL/Nixerus/blob/1fcd9b3371e8410a72a6a3ae3c3940076a8b3468/pkgs/apps/obs/fix-nix-plugin-path.patch

With all those changes obs seems to work fine.
