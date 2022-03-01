From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 01 Mar 2022 20:01:58 +0000
Message-ID: <161788.c1055808084@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1055808084
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This are things i noticed when testing:

- [x] When it's booted, i see the window overview. No idea how that happened. I should only see the Installer window.
- [X] installing with german locales work
- [ ] Check if there is a locale present in Calamares that is not in NixOS and lead to failure

![Screenshot from 2022-03-01 19-02-25](https://user-images.githubusercontent.com/91113/156237811-352d5302-dde1-45ef-8a21-5f5a944f3993.png)

"Welcome to Calamares" is not user friendly. A user does not have to know which software we use for the Installer.

- [x] Suggestion: "Welcome to the NixOS Installation."
- [x] The window should also be called: "NixOS Installation"

![Screenshot from 2022-03-01 19-08-33](https://user-images.githubusercontent.com/91113/156238030-4d4c50ed-de2c-4e0a-b8fd-0fc72abd4850.png)

- [ ] The install actually uses 6.6G! Also have some reserve for installing apps. Probably multiply by 2 to allow updates.

We still don't have official system requirements :(

![2022-02-26_20-39](https://user-images.githubusercontent.com/91113/156244808-03e0a31c-869a-48c6-8ee1-df50508149b8.png)

- [X] LUKS setup works
- [ ] but i have to type the password 2 times. that's annoying for the user and will discourage them from using a secure setup

that's different from NixOS install following manual. usually i'm asked only in stage 1, not grub

![Screenshot from 2022-03-01 22-02-49](https://user-images.githubusercontent.com/91113/156248808-8b349573-bf1e-4fe7-86e6-f99ddab3a7bb.png)
![Screenshot from 2022-03-01 22-06-37](https://user-images.githubusercontent.com/91113/156248919-fcb28fbb-4e9f-4657-84b8-a94693d6af24.png)

- [X] manual partitioning with one XFS partition works

![Screenshot from 2022-03-01 22-19-07](https://user-images.githubusercontent.com/91113/156253067-8175964d-36da-47ba-a880-1dd2b26e2b2d.png)

- [X] manual partitioning with one btrfs partition works

Instructions for manual partitioning should be added to the manual. At least before stable release!

- [ ] Install on GPT failed (BIOS)

Not sure if that dialog is true or default Calamares. In any case, the option name has a typo!

- [x] use actual option `bios-grub` (upstream issue https://github.com/calamares/calamares/issues/1894)

![Screenshot from 2022-03-01 22-47-55](https://user-images.githubusercontent.com/91113/156256365-122761f9-7586-4c5c-b254-664c1a12b9c8.png)

![Screenshot from 2022-03-01 22-48-40](https://user-images.githubusercontent.com/91113/156256739-65b8ab1c-8c72-4964-807e-7a592c96c10f.png)

![Screenshot from 2022-03-01 23-00-46](https://user-images.githubusercontent.com/91113/156256748-557772b5-ed8e-45f3-a2c3-75ba03fb048a.png)

A more useful and not so scary error dialog would be great!

Error:
```
=== START CALAMARES 3.2.44.3
2022-03-01 - 21:42:17 [1]: OsproberEntryList PartUtils::runOsprober(DeviceModel*)
    ERROR: os-prober cannot start. 
2022-03-01 - 21:59:28 [1]: void Calamares::ViewManager::onInstallationFailed(const QString&, const QString&)
    ERROR: Installation failed: "Boost.Python error in job \"nixos-customize-config\"." 
```

- [ ] Install on btrfs + swap failed

It should `swapon` manually created swap partitions even for the install. `nixos-generate-config` should do the rest...

![Screenshot from 2022-03-01 23-13-29](https://user-images.githubusercontent.com/91113/156259297-01490ce8-d911-4fa4-9df2-ae2b9e52dd32.png)

Error:

```
=== START CALAMARES 3.2.44.3
2022-03-01 - 21:42:17 [1]: OsproberEntryList PartUtils::runOsprober(DeviceModel*)
    ERROR: os-prober cannot start. 
2022-03-01 - 21:59:28 [1]: void Calamares::ViewManager::onInstallationFailed(const QString&, const QString&)
    ERROR: Installation failed: "Boost.Python error in job \"nixos-customize-config\"." 
```

- [X] Install on UEFI system with GPT works

- [X] Autologin works

![Screenshot from 2022-03-01 19-10-57](https://user-images.githubusercontent.com/91113/156238811-924607c5-70c8-477b-9de0-163f53a6bc3a.png)

The showcases switch too fast. I learned from conference streaming that i as a video mixer have to read the text slowly, twice and then switch the scene.

- [x] So please make the switch so slow that everyone can actually read it!

Better showcases for desktop users can be added in a later PR. Should be done before shipping stable release!

![Screenshot from 2022-03-01 19-12-29](https://user-images.githubusercontent.com/91113/156238919-907b5e1d-cafc-4000-88e3-bede3bf1deb2.png)

- [x] Can you add a button to see what's going on, for e.g. in case of an error. Even elementary OS has that!

![1_A0L01Q8mgDNFdjLbs66P6A](https://user-images.githubusercontent.com/91113/156247022-87bc487f-dec5-42c4-9f6e-54500ed38486.png)

- [ ] The end screen should include instruction how a user should proceed. 1. read manual if anything is unclear 2. edit configuration.nix to change the system. Use different desktop etc.

We can add selection of a desktop in a new PR.

_Thanks for your work._ This is a huge milestone for NixOS! :sparkles:
