From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome v2022.1.4 fails to compile esp32 firmware
Date: Sun, 20 Feb 2022 22:37:23 +0000
Message-ID: <161114.c1046336164@nixpkgs.nixlore.dev>
In-Reply-To: <161114@nixpkgs.nixlore.dev>
References: <161114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161114#issuecomment-1046336164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   File "/home/mog/code/dotfiles/esphome/.esphome/build/fireplace/post_build.py", line 3:

The `post_build.py` does not import esptool for me and looks like this:
```python
import shutil

# pylint: disable=E0602
Import("env")  # noqa


def esp8266_copy_factory_bin(source, target, env):
    firmware_name = env.subst("$BUILD_DIR/${PROGNAME}.bin")
    new_file_name = env.subst("$BUILD_DIR/${PROGNAME}-factory.bin")

    shutil.copyfile(firmware_name, new_file_name)


# pylint: disable=E0602
env.AddPostAction("$BUILD_DIR/${PROGNAME}.bin", esp8266_copy_factory_bin)  # noqa
```
<s>Could be because I'm only testing esp8266 here and you are using something else?</s> Log shows this is about the esp8266 as well.
