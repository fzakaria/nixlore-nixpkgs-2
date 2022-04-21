From: "selastingeorge" <selastingeorge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyprland compositor / wayland window manager
Date: Thu, 21 Apr 2022 13:58:11 +0000
Message-ID: <168392.c1105247357@nixpkgs.nixlore.dev>
In-Reply-To: <168392@nixpkgs.nixlore.dev>
References: <168392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168392#issuecomment-1105247357
X-GitHub-Login: selastingeorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building wlroots is totally a mess, it requires many packages. most of the time my system end up in a boot loop or any other issue. since wlroots current development (0.16.0) version requires latest packages, i use Debian Sid repository to obtain the packages.
so i created a bash script to automate installation of all the dependencies for building wlroots. i tried running script today, and the build succeed.

**warning :**  **Use at your own risk**

```
sudo apt update
sudo apt install -y git
sudo apt install -y libwacom-common
sudo apt install -y libwacom2
sudo apt install -y libinput-dev

sudo apt install -y software-properties-common debian-archive-keyring dirmngr
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 8B48AD6246925553
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 7638D0442B90D010
sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv-keys 648ACFD622F3D138
sudo apt-key adv --keyserver hkp://keyserver.ubuntu.com:80 --recv-keys 0E98404D386FA1D9
sudo add-apt-repository "deb http://ftp.de.debian.org/debian sid main"
sudo apt update

sudo apt install -y python3 python3-pip cmake
sudo pip3 install meson
sudo pip3 install ninja

sudo apt install -y libegl-dev libgles2-mesa-dev libxcb-render-util0-dev libxcb-icccm4-dev libpng-dev libxcb-shm0-dev

sudo apt-get install -y libwayland-dev libxkbcommon-dev libdrm-dev libegl-mesa0 libgbm-dev libudev-dev libpixman-1-dev wayland-protocols libseat-dev libxcb-dri3-dev libxcb-present-dev libxcb-xinput-dev libvulkan-dev glslang-tools

git clone https://git.sr.ht/~kennylevinsen/seatd
cd seatd
meson build
ninja -C build install

sudo apt install -y libavutil-dev libavcodec-dev libavformat-dev

sudo apt install -y libxcb-composite0-dev libxcb-res0-dev xwayland

sudo apt install -y autoconf
sudo apt install -y xutils-dev
sudo apt install -y libtool
sudo apt install -y xcb-proto

git clone https://gitlab.freedesktop.org/xorg/lib/libxcb-errors.git
cd libxcb-errors
git submodule update --init
./autogen.sh
sudo make install
cd ..

echo "Installation Completed successfully :)"
```

Don't forget to remove Sid repo once installation is completed.
