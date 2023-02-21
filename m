From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Tue, 21 Feb 2023 11:41:44 +0000
Message-ID: <204005.c1438334594@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1438334594
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first time I'm trying to review a nixpkgs pr and not very good with Nix yet, so sorry if I'm missing something obvious.

Here's what I did and where I'm stuck:

- I cloned nixpkgs
- Ran  `nix run nixpkgs#nixpkgs-review pr 204005`
- In the nix-shell I then ran `unityhub`
- It starts correctly
- I click "sign in"
- It then tries to redirect me, I guess back to the hub application itself, but that doesn't seem to work

Is there something I can do to make the sign-in work from this nix-shell so I can test further?

Edit: For reference, when I run `unityhub` this is the output:

```
❯ unityhub 
APPIMAGE env is not defined, current application is not an AppImage
[207073:0221/113355.476890:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[207073:0221/113355.484422:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
[207073:0221/113626.691910:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```

Edit: Figured out how to log in! So what I did:

- start `unityhub`
- click "Sign In"
- Your browser will open and redirect you to a blank page
- Right-click and view source
- Copy the url that starts with `unityhub://`
- Close unityhub
- Then run `unityhub` with the copied url like this: `unityhub unityhub://...`

First time I tried I got some error about my token being invalid, but a second try resolved that problem.

Now I'm on to trying to install Unity and opening a project. Will report back :D

Edit: It seems it picked up the unity installs I installed through the flatpak image. And opening a project with those worked.
I also installed a new version of Unity and created a new project with that, and that worked as well.
