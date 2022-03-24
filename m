From: "williballenthin" <williballenthin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3*Packages.unicorn fails to build on aarch64-darwin
Date: Thu, 24 Mar 2022 17:31:57 +0000
Message-ID: <165181.c1077868611@nixpkgs.nixlore.dev>
In-Reply-To: <165181@nixpkgs.nixlore.dev>
References: <165181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165181#issuecomment-1077868611
X-GitHub-Login: williballenthin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some digging, posting my notes here...

Note that the whl is named: `unicorn-2.0.0rc5.post1-py2.py3-none-macosx_10_6_arm64.whl`

Following the thread here: https://github.com/pypa/pip/issues/9138
```py
In [9]: import pip._vendor.packaging.tags

In [10]: list(pip._vendor.packaging.tags.mac_platforms())
Out[10]:
['macosx_12_0_arm64',
 'macosx_12_0_universal2',
 'macosx_11_0_arm64',
 'macosx_11_0_universal2',
 'macosx_10_16_universal2',
 'macosx_10_15_universal2',
 'macosx_10_14_universal2',
 'macosx_10_13_universal2',
 'macosx_10_12_universal2',
 'macosx_10_11_universal2',
 'macosx_10_10_universal2',
 'macosx_10_9_universal2',
 'macosx_10_8_universal2',
 'macosx_10_7_universal2',
 'macosx_10_6_universal2',
 'macosx_10_5_universal2',
 'macosx_10_4_universal2']
```
Looks like pip expects `universal2` for the binary format or `macosx_11_0` for the SDK.

I suspect this could be fixed during build, or perhaps by renaming the whl. Will continue to investigate.

via here:
https://user-images.githubusercontent.com/156560/159977328-a8db1b53-84cc-41f4-a689-eb0d1d467289.png
https://github.com/pypa/pip/blob/b2b7aefe2f4a40fb34039adaab39897e80df687c/src/pip/_vendor/packaging/tags.py#L390-L391

pip seems to think that `macosx_10_6_arm64.whl` would not ever be generated, so it doesn't look for whls in this format.

When I patch in the `arm64` binary format, installation succeeds:

https://user-images.githubusercontent.com/156560/159977797-51513a2d-1974-48d9-a4ea-0a37c97c0263.png

But this obviously isn't a great solution. So, I'll try to figure out how to fix the build so that it emits `macos_11_0` or similar.

According to here: https://realpython.com/python-wheels/
> 10_9 is the macOS developer tools SDK version used to compile the Python that in turn built this wheel.

`bdist_wheel` support cli options to override the Python tag and similar when generating the wheel: https://github.com/pypa/wheel/blob/66208910ab51f4008b034ef4833acfdc920f7606/tests/test_tagopt.py#L2
https://user-images.githubusercontent.com/156560/159988425-7faef4f2-c18a-4b7c-a957-016838921df1.png
