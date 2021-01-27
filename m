From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Wed, 27 Jan 2021 22:08:46 +0000
Message-ID: <106984.c768611252@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-768611252
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try those. It definitely seems like the error is similar to this suggestion from @kalbasit and @avdv https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-749721812

It seems like the linker is being passed a strange version of `-macosx_version_min 10.4.0`, but I have no idea where those values are coming from. It also seems that the `-sdk_version 10.12` is more modern, in the same linker command. I don't know if that would be an issue.

`
/nix/store/rih2pjsr7p9dwwa6j3kdvpw4gdka7ik6-cctools-binutils-darwin-949.0.1/bin/ld -Z -demangle -lto_library data_files/libLTO.dylib -dynamic -arch x86_64 -headerpad_max_install_names -macosx_version_min 10.4.0 -undefined dynamic_lookup -undefined dynamic_lookup -sdk_version 10.12 -no_uuid -S -filelist objects/filelist archive_files/libzip.a archive_files/libplatform_utils.a dylibs/libSystem.tbd archive_files/libfilesystem.a archive_files/libzlib_client.a archive_files/liberrors.a archive_files/liblogging.a archive_files/libzlib_checked_in.a
`
