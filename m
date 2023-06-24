From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: 0.10.8 -> 0.10.9
Date: Sat, 24 Jun 2023 19:12:37 +0000
Message-ID: <239083.c1605691644@nixpkgs.nixlore.dev>
In-Reply-To: <239083@nixpkgs.nixlore.dev>
References: <239083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239083#issuecomment-1605691644
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> getting:
> 
> ```
>          specified: sha256-5YzLEuqVBS16Ifrf63v7zcphVtiHm1iKc/IxplTcps4=
>             got:    sha256-FHU1ispIw9gCl1dKnLSm5iF+PfpuNUJeLePpXMOE4tk=
> ```

Ha, the serialization from tomlq is not stable across versions 🫠. The version bump in #238945 changed the output to start adding needless commas that it did not before

I'll come up with something more stable than modifying the lockfile with tomlq then and push that (probably some basic `sed` or something)
