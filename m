From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Thu, 26 Oct 2023 18:43:21 +0000
Message-ID: <253713.c1781681726@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1781681726
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's roughly it, but there are two important bits missing:
1. I can't keep up with everything that's going on. Someone needs to prepare a "bootstrapFiles manifest" with everything that needs uploading and the associated info (see below for what that means)
2. I can upload bootstrap tarballs, but I cannot remove them, so I am cautious when performing the upload as I cannot undo mistakes.

Here's the process I follow to upload a new tarball, @amjoseph-nixpkgs is probably the person most familiar with this, since I've uploaded a number of tarballs for them:

1. Look at the Hydra build linked on GH, make sure nothing is off (built the
right thing, on the right pkgs instance/channel/etc)
2. Check the build logs on Hydra, make sure there are no glaring issues that did
not end up failing the build
3. Get the nix-store path, and sha256's from GH
4. `nix build -L $storePath`
5. Get the `nixpkgs` commit which generated the tarball
6. Check it out, build it, make sure it's reproducible
7. Figure out the correct subpath for this tarball
    1. `x86_64-darwin` → `stdenv-darwin/x86_64`
8. Check that the hashes within match the ones from GH
9. Construct the upload path
    1. `s3://nixpkgs-tarballs/$os/$arch/$nixpkgs_commit`
    2. e.g. `s3://nixpkgs-tarballs/stdenv-darwin/x86_64/05ef940b94fe76e7ac06ea45a625adc8e4be96f9`
10. Upload it
    1. e.g. `aws s3 cp --recursive --acl public-read /nix/store/9h4d7s313wv3gkfwi493yr1wvdsz9lf2-stdenv-bootstrap-tools/on-server/ s3://nixpkgs-tarballs/stdenv-darwin/x86_64/05ef940b94fe76e7ac06ea45a625adc8e4be96f9`
11. Download the uploaded tarballs, check hashes from Hydra match the hashes from the local build and match the hashes that were downloaded.

Here's an example of this process being followed: https://github.com/NixOS/nixpkgs/pull/188334

This is very manual, and is a lot of work for me.

I think the coordination I'd like to see is:
1. A `boostrapTarballManifest` file, which contains all the info above for all the tarballs we want to upload.
3. A review process where, after the manifest is created for a given nixpkgs revision, folks share the burden of validating the tarballs (i.e. the work I do of looking through build logs, re-building the tarballs and verifying that they are reproducible, etc.)
4. A tool I can use to ingest said manifest after it's been reviewed, and upload all the tarballs

I am happy to hack on (3), but I can't do the work of figuring out what (1) and (2) should look like, I think the stakeholders here should collaborate to define that.
