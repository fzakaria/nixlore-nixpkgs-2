From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: image builds (post #91084) fail when multiple are run at once
Date: Thu, 05 Nov 2020 16:00:18 +0000
Message-ID: <102494.c722469355@nixpkgs.nixlore.dev>
In-Reply-To: <102494@nixpkgs.nixlore.dev>
References: <102494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102494#issuecomment-722469355
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so maybe it's worth noting that I'm building multiple images in separate docker images with `/nix` mounted as shared, which I originally assumed wouldn't really impact this but might. 

Also, another symptom I'm getting is when I try to do the whole `$(nix-build -A streamDocker) | gzip --fast | skopeo copy docker-archive:/dev/stdin ...` thing I get the following error message:

```
FATA[0140] Error writing blob: Patch "https://gcr.io/v2/my-project/my-image/blobs/uploads/AJAD5v1X8PMsNg9Nq6jMWTPEKE1noB_o5FW5yu54vxAJF8qYo8HxnuUuzLDLHVX2MVmEMF
GDLrOleiRoL7ACws4": Digest did not match, expected sha256:d35ba6044a3cffbea7e46ec2bb1de2804badeda502c89ad57cb50bb95854cbcf, got sha256:d16690d9a3f21ef7433d7bfe8325bea55d7e4ce18ca13e928447746df14c3e0c
```

which I assume is the same symptom

---


> - If your system is approaching its memory limits
 
doesn't look like it, no 

> - If you can reliably reproduce it with using smaller docker images (eg. the example I posted above)

I'll give it a shot

> - The full log of the build, in case there is a clue hidden there. If this is not possible, could you double check if there is anything pointing out to a failing thread or another Python exception.

No, it just prints the stacktrace in the OP right after the list of layers and their nix store path contents.
