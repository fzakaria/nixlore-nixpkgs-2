From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recoll rclimg @INC
Date: Wed, 26 Apr 2023 11:55:35 +0000
Message-ID: <228314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228314
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when running `recollindex` on images (mime-type image/*), rclimg is called and fails with

```
Can't locate Image/ExifTool.pm in @INC (you may need to install the Image::ExifTool module) (@INC contains: /nix/store/p4kc21xjdp11sgsmp804g0w1ya8irl1s-perl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi /nix/store/p4kc21xjdp11sgsmp804g0w1ya8irl1s-perl-5.36.0/lib/perl5/site_perl/5.36.0 /nix/store/p4kc21xjdp11sgsmp804g0w1ya8irl1s-perl-5.36.0/lib/perl5/5.36.0/x86_64-linux-thread-multi /nix/store/p4kc21xjdp11sgsmp804g0w1ya8irl1s-perl-5.36.0/lib/perl5/5.36.0) at /nix/store/zdjxabbnwvkm039l3m2csc8yj55fhk62-recoll-1.32.7/share/recoll/filters/rclimg line 154.
BEGIN failed--compilation aborted at /nix/store/zdjxabbnwvkm039l3m2csc8yj55fhk62-recoll-1.32.7/share/recoll/filters/rclimg line 154.
```

### Steps To Reproduce
- configure recoll to include some directories containing images (jpg, png, etc.)
- run recollindex

### Expected behavior
recollindex calling rclimg without failure

### Notify maintainers
@jcumming

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.12, NixOS, 22.11 (Raccoon), 22.11.20230424.f536431`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - channels(woffs): `""`
 - nixpkgs: `/nix/store/mjwn8yvvd2j83srwbphsfpph6j3rkj58-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228314
