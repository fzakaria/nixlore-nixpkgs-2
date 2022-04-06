From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Wed, 06 Apr 2022 19:49:29 +0000
Message-ID: <165477.c1090708032@nixpkgs.nixlore.dev>
In-Reply-To: <165477@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#issuecomment-1090708032
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neurolabusc, thank you for popping into the thread. I added support for your Cloudflare zlib fork in 438489a. 

**Some considerations:**

- The Cloudflare zlib fork only has a `gcc.amd64` branch, so I'm not sure what will happen if someone tries to compile this package with `withCloudflareZlib` on another architecture.
- I'm not using the yaml-cpp and OpenJPEG sources you defined since there are variants packaged for NixOS. However, it looks like NixOS [provides](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/development/libraries/openjpeg/default.nix) OpenJPEG 2.4.0, as opposed to 2.1.

Let me know what you think 🙂.
