From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: userns for nixbld?
Date: Thu, 17 Dec 2020 10:37:29 +0000
Message-ID: <107090.c747357515@nixpkgs.nixlore.dev>
In-Reply-To: <107090@nixpkgs.nixlore.dev>
References: <107090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107090#issuecomment-747357515
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in this ticket, even I'm not convinced this is something Nix should do. I agree, if it does happen, it should be a separate feature for now.

> Regarding your goal of creating multi-arch images, did you try uploading the skopeo-generated image through other means? It seems like skopeo may be suitable for combining the images, but just not for uploading it, at this time.

The directory created by the skopeo copies isn't valid, or at least it doesn't look like any multi-image manifest list I've seen thus far. I also haven't found any tool that could push it.

I have found that skopeo will copy a multi-image OCI path created by buildah when given an otherwise ignored tag (the directory created by the push command here: https://github.com/containers/buildah/issues/2858#issuecomment-747287342).

This OCI directory is very similar to the output created by the double skopeo copy. I think it's close enough that a little shell scripting and turn one into the other. I'll give this a try after work, if successful I won't need buildah at all.

I'm going to go ahead and close this in the meantime.
