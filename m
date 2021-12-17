From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 17 Dec 2021 01:08:41 +0000
Message-ID: <124556.c996340186@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-996340186
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had a chance to poke at these wrappers yet, but this seems like a fair place to register that I may need a programmatic way to associate them with their wrapped executables. 

I noted this tentatively back in nixos/rfcs#75, and at the time I was imagining a metadata dotfile alongside the wrapper. I didn't realize there was work under-way here, and the feature I needed this for has been in nixpkgs for a few months. Luckily I noticed toonn mention this on discourse. 😊

Basically:
1. resholve uses [binlore](https://github.com/NixOS/nixpkgs/blob/08b791a01b35f693d8bb57322da498a7e04a6b62/pkgs/development/tools/analysis/binlore/default.nix) to [collect some information about executables](https://github.com/NixOS/nixpkgs/blob/a649cbca0948c39c43c63b790c75b5b6e4db1564/pkgs/development/misc/resholve/resholve-utils.nix#L68).
2. part of this analysis [maps Shell wrappers to wrapped executables by parsing the exec out of the Shell wrapper](https://github.com/abathur/binlore/blob/833d6b1a8731dcf7af40073dd7a5671f5da5b7fa/execers.yall#L14-L41) in order to associate information derived from the executable with the wrapper as well.
