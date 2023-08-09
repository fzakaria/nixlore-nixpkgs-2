From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Wed, 09 Aug 2023 13:36:26 +0000
Message-ID: <179713.c1671341995@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1671341995
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great thanks! It now works without `leaveDotGit`! I successfully built `openocd-rp2040` and ran it.
However when doing `nixpkgs-review pr 179713`  it fails with
```
/nix/store/ir0j7zqlw9dc49grmwplppc7gh0s40yf-bash-5.2-p15/bin/bash ./libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I.   -I./src -I./src -DPKGDATADIR=\"/nix/store/9rxgqla7jf48vmysi2m1gnsm9i8ihvqa-openo>
src/jtag/drivers/linuxgpiod.c:348:26: error: 'GPIOD_LINE_REQUEST_FLAG_ACTIVE_LOW' undeclared (first use in this function)
  348 |                 flags |= GPIOD_LINE_REQUEST_FLAG_ACTIVE_LOW;
      |                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/jtag/drivers/linuxgpiod.c:350:16: error: variable 'config' has initializer but incomplete type
  350 |         struct gpiod_line_request_config config = {
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~
src/jtag/drivers/linuxgpiod.c:351:18: error: 'struct gpiod_line_request_config' has no member named 'consumer'
  351 |                 .consumer = "OpenOCD",
      |                  ^~~~~~~~
src/jtag/drivers/linuxgpiod.c:351:29: error: excess elements in struct initializer [-Werror]
  351 |                 .consumer = "OpenOCD",
      |                             ^~~~~~~~~
src/jtag/drivers/linuxgpiod.c:351:29: note: (near initialization for 'config')
src/jtag/drivers/linuxgpiod.c:352:18: error: 'struct gpiod_line_request_config' has no member named 'request_type'
  352 |                 .request_type = dir,
      |                  ^~~~~~~~~~~~
src/jtag/drivers/linuxgpiod.c:352:33: error: excess elements in struct initializer [-Werror]
  352 |                 .request_type = dir,
      |                                 ^~~
src/jtag/drivers/linuxgpiod.c:352:33: note: (near initialization for 'config')
src/jtag/drivers/linuxgpiod.c:353:18: error: 'struct gpiod_line_request_config' has no member named 'flags'
  353 |                 .flags = flags,
      |                  ^~~~~
src/jtag/drivers/linuxgpiod.c:353:26: error: excess elements in struct initializer [-Werror]
  353 |                 .flags = flags,
      |                          ^~~~~
src/jtag/drivers/linuxgpiod.c:353:26: note: (near initialization for 'config')
src/jtag/drivers/linuxgpiod.c:350:42: error: storage size of 'config' isn't known
  350 |         struct gpiod_line_request_config config = {
      |                                          ^~~~~~
src/jtag/drivers/linuxgpiod.c:356:18: error: implicit declaration of function 'gpiod_line_request'; did you mean 'gpiod_line_request_get_fd'? [-Werror=implicit-function-declaration]
  356 |         retval = gpiod_line_request(gpiod_line[idx], &config, val);
      |                  ^~~~~~~~~~~~~~~~~~
      |                  gpiod_line_request_get_fd
src/jtag/drivers/linuxgpiod.c:350:42: error: unused variable 'config' [-Werror=unused-variable]
  350 |         struct gpiod_line_request_config config = {
      |                                          ^~~~~~
mv -f src/jtag/drivers/.deps/libocdjtagdrivers_la-libusb_helper.Tpo src/jtag/drivers/.deps/libocdjtagdrivers_la-libusb_helper.Plo
cc1: all warnings being treated as errors
```
