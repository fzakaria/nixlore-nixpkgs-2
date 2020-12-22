From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.8.1 -> 5.9.0
Date: Tue, 22 Dec 2020 20:30:07 +0000
Message-ID: <107409.c749761376@nixpkgs.nixlore.dev>
In-Reply-To: <107409@nixpkgs.nixlore.dev>
References: <107409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107409#issuecomment-749761376
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package builds fine, but I can't actually run it:
```
2020-12-22 12:28:51,539 | ERROR | ulauncher: except_hook() | Uncaught exception
Traceback (most recent call last):
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/lib/python3.8/site-packages/ulauncher/config.py", line 68, in get_data_path
    return paths[0]
IndexError: list index out of range

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/bin/..ulauncher-wrapped-wrapped", line 29, in <module>
    main()
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/lib/python3.8/site-packages/ulauncher/main.py", line 128, in main
    window = UlauncherWindow.get_instance()
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/lib/python3.8/site-packages/ulauncher/utils/decorator/singleton.py", line 19, in wrapper
    instance = fn(*args, **kwargs)
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/lib/python3.8/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 55, in get_instance
    return cls()
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/lib/python3.8/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 63, in __new__
    builder = Builder.new_from_file('UlauncherWindow')
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/lib/python3.8/site-packages/ulauncher/ui/windows/Builder.py", line 47, in new_from_file
    ui_filename = get_data_file('ui', '%s.ui' % (builder_file_name,))
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/lib/python3.8/site-packages/ulauncher/config.py", line 42, in get_data_file
    return os.path.join(get_data_path(), *path_segments)
  File "/nix/store/vyzs4nm0s9gr81nsifgrm7bvq2fd9fj7-ulauncher-5.9.0/lib/python3.8/site-packages/ulauncher/config.py", line 70, in get_data_path
    raise ProjectPathNotFoundError()
ulauncher.config.ProjectPathNotFoundError
```
