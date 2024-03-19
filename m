From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: does not build reproducibly
Date: Tue, 19 Mar 2024 15:29:47 +0000
Message-ID: <230289.c2007497052@nixpkgs.nixlore.dev>
In-Reply-To: <230289@nixpkgs.nixlore.dev>
References: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289#issuecomment-2007497052
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback! 

> The same problem is there too.
> 
> $UntrustedVendor simply says "Please copy `$badBinary` to `${MESON_INSTALL_DESTDIR_PREFIX}/${badBinary}` and run the officially sanctioned (provided by libcamera) `src/ipa/ipa-checksum-install.sh` script to circumvent the restrictions.

Right - we wouldn't include `ipa-checksum-install.sh` in the binary package, so this would also require saying to the user "ok now download the libcamera sources and get the ipa-checksum-install.sh from there".

> It's definitely a difficult problem :-( The key issue is /we/ should not supply the means that makes it easy for $UntrustedVendor to circumvent any restriction we put in place.
> 
> It's too close to leaving the key under the mat of the front door ...
> 
> And needing to link the modules to libcamera, makes it very tricky to add the checksums to libcamera with the linker directly.

Of course libcamera being open source, there is no *entirely* foolproof mechanism possible (taken to extremes $UntrustedVendor can just tell people to use their fork of libcamera, or patch the binary to not perform the signature check...) - but we can see how far we can stretch making it hard for them.

A simple improvement might be to give the script a name that makes it more obvious that this script is meant as an implementation detail of the build process and not something users should be invoking directly (`libcamera-internal-ipa-checksum-install.sh`?), and perhaps require `--this-is-insecure-when-performed-outside-of-the-build --i-know-what-i-am-doing` flags. Would that work?

Beyond that, perhaps we could see if we can somehow embed the script into the meson build in a way that makes it impossible to invoke it outside of the build. Does that seem necessary?
