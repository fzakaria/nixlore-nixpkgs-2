From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Wed, 01 Sep 2021 13:17:19 +0000
Message-ID: <133550.c910276804@nixpkgs.nixlore.dev>
In-Reply-To: <133550@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#issuecomment-910276804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is bug in fwupd, it hardcodes build directory in installed tests:

```
FuPluginWacomUsb:ERROR:../plugins/wacom-usb/fu-self-test.c:68:fu_wac_firmware_xml_func: assertion failed (error == NULL): Failed to open file ?/build/fwupd-1.6.3/src/fuzzing/wacom.builder.xml?: No such file or directory (g-file-error-quark, 4)
Bail out! FuPluginWacomUsb:ERROR:../plugins/wacom-usb/fu-self-test.c:68:fu_wac_firmware_xml_func: assertion failed (error == NULL): Failed to open file ?/build/fwupd-1.6.3/src/fuzzing/wacom.builder.xml?: No such file or directory (g-file-error-quark, 4)
```

We will probably need to install those files and then use [`TESTDATADIR_DST`](https://github.com/fwupd/fwupd/blob/f6a8c740e0c3fea700cdc51989155e771c174518/src/fu-self-test.c#L130).
