From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pitivi crashes with gtk errors on startup
Date: Thu, 22 Oct 2020 10:30:28 +0000
Message-ID: <89691.c714398705@nixpkgs.nixlore.dev>
In-Reply-To: <89691@nixpkgs.nixlore.dev>
References: <89691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89691#issuecomment-714398705
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a different error with nix on Ubuntu on `master` commit 02daf3f07688e89d41bbcafca3788edf648a6b31:
```
  File "/nix/store/nz4v5db5b93p0s3a7s5lrhnqyk403zn6-pitivi-0.999/bin/..pitivi-wrapped-wrapped", line 169, in <module>
    _run_pitivi()
  File "/nix/store/nz4v5db5b93p0s3a7s5lrhnqyk403zn6-pitivi-0.999/bin/..pitivi-wrapped-wrapped", line 146, in _run_pitivi
    from pitivi import application
  File "/nix/store/nz4v5db5b93p0s3a7s5lrhnqyk403zn6-pitivi-0.999/lib/pitivi/python/pitivi/application.py", line 34, in <module>
    from pitivi.mainwindow import MainWindow
  File "/nix/store/nz4v5db5b93p0s3a7s5lrhnqyk403zn6-pitivi-0.999/lib/pitivi/python/pitivi/mainwindow.py", line 42, in <module>
    from pitivi.medialibrary import AssetThumbnail
  File "/nix/store/nz4v5db5b93p0s3a7s5lrhnqyk403zn6-pitivi-0.999/lib/pitivi/python/pitivi/medialibrary.py", line 173, in <module>
    class AssetThumbnail(Loggable):
  File "/nix/store/nz4v5db5b93p0s3a7s5lrhnqyk403zn6-pitivi-0.999/lib/pitivi/python/pitivi/medialibrary.py", line 189, in AssetThumbnail
    EMBLEMS[status].append(GdkPixbuf.Pixbuf.new_from_file_at_size(
gi.repository.GLib.Error: gdk-pixbuf-error-quark: Couldn’t recognize the image file format for file “/nix/store/nz4v5db5b93p0s3a7s5lrhnqyk403zn6-pitivi-0.999/share/pitivi/pixmaps/asset-proxied.svg” (3)
```
On `nixos-20.03` on Ubuntu it works.
