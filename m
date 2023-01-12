From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxmaxima: 22.05.0 -> 22.12.0
Date: Thu, 12 Jan 2023 18:28:25 +0000
Message-ID: <210361.c1380831371@nixpkgs.nixlore.dev>
In-Reply-To: <210361@nixpkgs.nixlore.dev>
References: <210361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210361#issuecomment-1380831371
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Thanks for addressing the issue and updating `wxmaxima`! The update looks good to me and works fine.


While testing `wxmaxima` with `sway` as the window manager I encountered two issues (that were already present before the version bump, so they might be resolved in a separate pr):

1. Trying to open or save files crashes the application

       (wxmaxima:196949): GLib-GIO-ERROR **: 18:51:23.726: No GSettings schemas are installed on the system

    This is fixed by setting `XDG_DATA_DIRS` as proposed in #72282.
1. The input field for Greek letters is either transparent (when the window isn't in full screen)
   ![transparent background](https://user-images.githubusercontent.com/105428155/212144619-c55f6083-31af-4f87-8a7c-8b633a0ac26b.png)
    or just black (when the window is in full screen)
    ![Black background](https://user-images.githubusercontent.com/105428155/212144632-613e3916-0e4d-4313-93ff-6c6ee20a6c21.png)

   I'm not sure what's the reason for this behavior and if it's related to packaging. A similar issue occurs while using `gnome`. The UI for Greek letters just flickers constantly.
