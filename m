From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdm: The Dark Mod fails to start on NixOS 20.09
Date: Sun, 27 Sep 2020 13:14:10 +0000
Message-ID: <98936.c699634195@nixpkgs.nixlore.dev>
In-Reply-To: <98936@nixpkgs.nixlore.dev>
References: <98936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98936#issuecomment-699634195
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a version update in master. I don't know when it'll land in
unstable (maybe it already did?) or stable.

On Sun, Sep 27, 2020, 14:31 Tom F <notifications@github.com> wrote:

> *Describe the bug*
> A clear and concise description of what the bug is.
>
> *To Reproduce*
> Steps to reproduce the behavior:
>
>    1. Install pkgs.tdm
>    2. Execute tdm_updater
>    3. Execute tdm
>
> *Expected behavior*
> tdm starts.
>
> *Actual behaviour*
>
> tdm starts with a black error and has stderr errors such as:
>
> ----- R_ReloadARBPrograms -----
> WARNING:LoadARBProgram: 'glprogs/test.vfp' not found
> WARNING:LoadARBProgram: 'glprogs/test.vfp' not found
> WARNING:LoadARBProgram: 'glprogs/interaction.vfp' not found
> WARNING:LoadARBProgram: 'glprogs/interaction.vfp' not found
> glprogs/bumpyEnvironment.vfp 5
> glprogs/bumpyEnvironment.vfp 6
> WARNING:LoadARBProgram: 'glprogs/ambientLight.vfp' not found
> WARNING:LoadARBProgram: 'glprogs/ambientLight.vfp' not found
> WARNING:LoadARBProgram: 'glprogs/shadow.vp' not found
> glprogs/environment.vfp 3
> glprogs/environment.vfp 4
> WARNING:LoadARBProgram: 'glprogs/test_direct.vfp' not found
> WARNING:LoadARBProgram: 'glprogs/test_direct.vfp' not found
> WARNING:LoadARBProgram: 'glprogs/interaction_direct.vfp' not found
> WARNING:LoadARBProgram: 'glprogs/interaction_direct.vfp' not foun
>
> *Additional context*
>
> It looks like the problem might be that pkgs.tdm and the assets downloaded
> via tdm_updater are different versions:
>
> $ ls -lah $(which tdm)
> lrwxrwxrwx 1 root root 60 Jan  1  1970 /run/current-system/sw/bin/tdm -> /nix/store/izddmzwjwv6aaim6kq65lbyax4qp6qf5-tdm-2.07/bin/tdm
> $ tail ~/.local/share/tdm/tdm_version_info.txt
> filesize = 17967512
>
> [Version2.08 File thedarkmod.x86]
> crc = 38ef5a25
> filesize = 18517512
>
> [Version2.08 File TheDarkModx64.exe]
> crc = 160957d2
> filesize = 19812352
>
> ** Workaround
>
> cd ~/.local/share/tdm && steam-run ./thedarkmod.x64
>
> (Steam isn't actually used for this. This is just a lazy way to run FHS
> programs.)
>
> *Notify maintainers*
> @cizra <https://github.com/cizra>
>
> *Metadata*
>
> Maintainer information:
>
> # a list of nixpkgs attributes affected by the problemattribute: tdm# a list of nixos modules affected by the problemmodule:
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/98936>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAQIQFY23J67EFUOY4FVJM3SH4PB5ANCNFSM4R3QCTZQ>
> .
>
