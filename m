From: "IanLuo" <IanLuo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Sun, 30 Jul 2023 04:46:39 +0000
Message-ID: <243448.c1657041765@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1657041765
X-GitHub-Login: IanLuo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another issue for iOS debugging. In the `podhelper`, the path throught the error above is hard coded, 


```
packages/flutter_tools/bin/podhelper.rb

# This podhelper script is at $FLUTTER_ROOT/packages/flutter_tools/bin.
# Add search paths from $FLUTTER_ROOT/bin/cache/artifacts/engine.
  artifacts_dir = File.join('..', '..', '..', '..', 'bin', 'cache', 'artifacts', 'engine')
  debug_framework_dir = File.expand_path(File.join(artifacts_dir, 'ios', 'Flutter.xcframework'), __FILE__)

  unless Dir.exist?(debug_framework_dir)
    # iOS artifacts have not been downloaded.
    raise "#{debug_framework_dir} must exist. If you're running pod install manually, make sure \"flutter precache --ios\" is executed first"
  end
```

but the engine files are located in `flutter-cache-dir`, in another store derivation, from where the podhelper was executing, it was not able to located the files. 

According to the source code, flutter will use the cache correctly if there's a `FLUTTER_CACHE_DIR` defined, but in this case it won't work, maybe to added a symlink to the `flutter-cache-dir` from the flutter derivation is better?
