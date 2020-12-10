From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi-pdfreader 2.01
Date: Thu, 10 Dec 2020 03:18:59 +0000
Message-ID: <96647.c742210267@nixpkgs.nixlore.dev>
In-Reply-To: <96647@nixpkgs.nixlore.dev>
References: <96647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96647#issuecomment-742210267
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run `kodi` from NixOS `20.09`, and then imperatively install the `pdfreader` [plugin](https://github.com/i96751414/plugin.image.pdfreader/archive/v2.0.1.zip) from inside `kodi` with this configuration:
```
nix-shell -p 'kodi.override { plugins = [ (python2Packages.pillow // { extraRuntimeDependencies = []; }) ]; }'
```
When I tried to load a `pdf` [file](https://www.learningcontainer.com/wp-content/uploads/2019/09/sample-pdf-with-images.pdf) with images I ran into the following error, though:
```
2020-12-10 03:11:33.069 T:140064285767424   ERROR: EXCEPTION Thrown (PythonToCppException) : -->Python callback/script returned the following error<--
                                             - NOTE: IGNORING THIS CAN LEAD TO MEMORY LEAKS!
                                            Error Type: <type 'exceptions.TypeError'>
                                            Error Contents: str() takes at most 1 argument (2 given)
                                            Traceback (most recent call last):
                                              File "/home/andersea/.kodi/addons/plugin.image.pdfreader/default.py", line 3, in <module>
                                                run()
                                              File "/home/andersea/.kodi/addons/plugin.image.pdfreader/lib/reader.py", line 78, in run
                                                play_images(data)
                                              File "/home/andersea/.kodi/addons/plugin.image.pdfreader/lib/reader.py", line 34, in play_images
                                                add_page("%s %d" % (utils.translate(30017), i), img, thumbnails.get_thumbnail(str(i)))
                                              File "/home/andersea/.kodi/addons/plugin.image.pdfreader/lib/thumbnails.py", line 74, in get_thumbnail
                                                generate_thumbnail(text, 512, 512, font_file, 200, 0, 160, thumbnail_path, draw_shadow=True)
                                              File "/home/andersea/.kodi/addons/plugin.image.pdfreader/lib/thumbnails.py", line 30, in generate_thumbnail
                                                text = str(text, "utf-8")
                                            TypeError: str() takes at most 1 argument (2 given)
                                            -->End of Python script error report<--
2020-12-10 03:11:33.189 T:140064302552832   ERROR: GetDirectory - Error getting plugin://plugin.image.pdfreader/play_images_z/eNq9kLEKwzAMRH8laK6tpmN%2FpZQgkOq4jW1hO2Qo%2FfcaZ82c7bjj7sF9wQdyUuA%2BPADnFAQpsuQihPaT2ONaJDNVQmJOcepSl9X5aHvVKr%2ByUOtglaC472GhoIuYFprN19ns9nS1b3VwGc5gjSeybp31bDDP7Us4XoLfH6hMhbA%3D
2020-12-10 03:11:33.202 T:140066995090368   ERROR: CGUIMediaWindow::GetDirectory(plugin://plugin.image.pdfreader/play_images_z/eNq9kLEKwzAMRH8laK6tpmN%2FpZQgkOq4jW1hO2Qo%2FfcaZ82c7bjj7sF9wQdyUuA%2BPADnFAQpsuQihPaT2ONaJDNVQmJOcepSl9X5aHvVKr%2ByUOtglaC472GhoIuYFprN19ns9nS1b3VwGc5gjSeybp31bDDP7Us4XoLfH6hMhbA%3D) failed
```
This doesn't really look to be NixOS related, though... :thinking:
