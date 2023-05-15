From: "Jingles52" <Jingles52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] platformio: Provide dependencies for esp-idf
Date: Mon, 15 May 2023 22:56:45 +0000
Message-ID: <229461.c1548722812@nixpkgs.nixlore.dev>
In-Reply-To: <229461@nixpkgs.nixlore.dev>
References: <229461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229461#issuecomment-1548722812
X-GitHub-Login: Jingles52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled `airgradient-outdoor.yaml` from https://forum.airgradient.com/t/outdoor-monitor-esphome-configuration/823 and the dependencies seem to be there. However, there are still two errors in the log:
```
Installing ESP-IDF's Python dependencies
Collecting cryptography<35.0.0,>=2.1.4
  Using cached cryptography-3.4.8-cp36-abi3-manylinux_2_24_x86_64.whl (3.0 MB)
Collecting pyparsing<2.4.0,>=2.0.3
  Using cached pyparsing-2.3.1-py2.py3-none-any.whl (61 kB)
Collecting kconfiglib==13.7.1
  Using cached kconfiglib-13.7.1-py2.py3-none-any.whl (145 kB)
Collecting cffi>=1.12
  Using cached cffi-1.15.1-cp310-cp310-manylinux_2_17_x86_64.manylinux2014_x86_64.whl (441 kB)
Collecting pycparser
  Using cached pycparser-2.21-py2.py3-none-any.whl (118 kB)
Installing collected packages: pyparsing, pycparser, kconfiglib, cffi, cryptography
  Attempting uninstall: pyparsing
    Found existing installation: pyparsing 3.0.9
    Uninstalling pyparsing-3.0.9:
ERROR: Could not install packages due to an OSError: [Errno 30] Read-only file system: 'WHEEL'


[notice] A new release of pip is available: 23.0.1 -> 23.1.2
[notice] To update, run: python3.10 -m pip install --upgrade pip
*** Error 1
```
Seems like we need an older version of `pyparsing`.

Additionally, at the very end, the linker script generation fails:
```
Linking .pioenvs/airgradient_outdoor/bootloader.elf
Building .pioenvs/airgradient_outdoor/bootloader.bin
esptool.py v4.4
Creating esp32c3 image...
Merged 1 ELF section
Successfully created esp32c3 image.
linker script generation failed for /home/dmitriy/.platformio/packages/framework-espidf/components/esp_system/ld/esp32c3/sections.ld.in
ERROR: failed to parse /home/dmitriy/.platformio/packages/framework-espidf/components/esp_event/linker.lf
required keys ['entries'] for fragment not found, found '['  (at char 41), (line:2, col:5)
*** [.pioenvs/airgradient_outdoor/sections.ld] Error 1
========================= [FAILED] Took 97.89 seconds =========================
```
This looks caused by the first error.
