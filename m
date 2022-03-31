From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Thu, 31 Mar 2022 15:17:37 +0000
Message-ID: <165112.rc839734696@nixpkgs.nixlore.dev>
In-Reply-To: <165112.rc833766015@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev> <165112.rc833766015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#discussion_r839734696
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -150,7 +150,16 @@ convertDesktopFile() {
> [...]
> +      local -r exec="$macOSExec"
> +    else
> +      local -r execRaw=$(getDesktopParam "${file}" "Exec")
> +      local -r exec="${execRaw// %[fFuUick]}"
> +      if [[ "$exec" != "$execRaw" ]]; then
> +        echo "desktopToDarwinBundle: Application bundles do not understand desktop entry field codes. Changed '$execRaw' to '$exec'."
> +      fi
> +    fi

> I haven't added any special handling of `%f` or `%u`, so multiple arguments passed to such a program would simply silently be ignored. I'm not sure that's very nice behavior. Should we loop over `$@` and fork the program for each argument?

This is the part I’ve not been sure about, so I did some digging.

First, I put together a simple app that just displays the command-line arguments and associated it with the `public.text` UTI. When I opened text files, it displayed just the `argv[0]`. Not sure whether that was because the app was a SwiftUI app (and the framework was mangling `CommandLine.arguments`), I also tried an Objective-C app that just displays an `NSAlert`. Same thing.

So I did some searching to see how apps are supposed to receive files and URLs. The [answer][so] is Finder calls one of the following methods on the app’s `NSApplicationDelegate`. I don’t know how the invocation works, but if it uses the command-line as part of the process, those arguments do not make it to `main`.

* [`application:openFile`][openFile]
* [`application:openFiles`][openFiles]
* [`application:openURLs`][openURLs]

I think the only approach that will work is to strip `%f` and `%u` and rely on whatever UI framework the app uses to implement the necessary support in its platform-specific stuff for Darwin. Both [GKT][gtk-delegate] and [Qt][qt-delegate] do this, and Electron presumably does as well since my association with the `element:` URL scheme worked without handling it in the script.

[so]: https://stackoverflow.com/questions/2998203/how-to-make-finder-open-with-work-for-my-application-xcode-os-x
[openFile]: https://developer.apple.com/documentation/appkit/nsapplicationdelegate/1428612-application
[openFiles]: https://developer.apple.com/documentation/appkit/nsapplicationdelegate/1428742-application
[openURLs]: https://developer.apple.com/documentation/appkit/nsapplicationdelegate/2887193-application
[gtk-delegate]: https://gitlab.gnome.org/GNOME/gtk/-/blob/main/gtk/gtkapplication-quartz.c
[qt-delegate]: https://github.com/qt/qtbase/blob/3fcdb6cb6e35a37f9b511ec2705336102c194d6b/src/plugins/platforms/cocoa/qcocoaapplicationdelegate.mm
