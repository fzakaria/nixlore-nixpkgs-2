From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia driver does not build on latest 22.05 channel release
Date: Thu, 23 Jun 2022 00:14:15 +0000
Message-ID: <178653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178653
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
My system configuration no longer builds as of
```
❯ nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"22.05.1105.f91f4c0fb60"
```
The relevant error appears to be
```
$ sudo nixos-rebuild switch
...
error: derivation '/nix/store/b1flxw069gkn3anj3q6wday7ahn2bvnd-linux-5.15.47-modules.drv' requires non-existent output 'bin' from input derivation '/nix/store/avxbrgbyf28950zq5vx5q615fic7rrmw-nvidia-x11-515.48.07-5.15.47.drv'
```
cc'ing maintainer @jonringer

### Steps to reproduce
My `/etc/nixos/configuration.nix`:
```nix
{ config, modulesPath, lib, pkgs, ... }: 
# Note that if I override with the following commented out driver it seems to work:
#let
#  # See https://discourse.nixos.org/t/how-to-use-nvidia-v100-a100-gpus/17754/8
#  nvdriver = pkgs.linuxPackages.nvidia_x11.overrideAttrs (oldAttrs: rec {
#    src = pkgs.fetchurl {
#      url = "https://us.download.nvidia.com/tesla/${version}/NVIDIA-Linux-x86_64-${version}.run";
#      hash = "sha256-8qQh2ug2MY08DZZFnMs68n6Q5QyVsPqkKIr3Ynnl1pA=";
#    };
#    version = "510.47.03";
#    #version = "515.43.04";
#  });
#in
{
  imports = [ 
    "${modulesPath}/virtualisation/amazon-image.nix"
    ./cachix.nix
  ];
  ec2.hvm = true;

  users.users.skainswo = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
    shell = pkgs.zsh;
    # Using Tailscale SSH now... But NixOS wisely requires at least one way to conventionally SSH in to the machine.
    openssh.authorizedKeys.keys = [ "censored" ];
  };

  # NVIDIA drivers, etc.
  nixpkgs.config.allowUnfree = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.nvidiaPersistenced = true;
  hardware.opengl.enable = true;
  hardware.opengl.driSupport32Bit = true;
}
```
and the complete error log:
```
skainswo in doodoo in ~ took 1m39s 
❯ sudo nixos-rebuild switch --upgrade-all
unpacking channels...
unpacking channels...
unpacking channels...
building Nix...
building the system configuration...
trace: warning: Strict reverse path filtering breaks Tailscale exit node use and some subnet routing setups. Consider setting `networking.firewall.checkReversePath` = 'loose'
trace: warning: system.stateVersion is not set, defaulting to 22.05. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.
these 23 derivations will be built:
  /nix/store/064kgrc5cwjn1228a2qpj8dd20d4cg16-NVIDIA-Linux-x86_64-515.48.07.run.drv
  /nix/store/avxbrgbyf28950zq5vx5q615fic7rrmw-nvidia-x11-515.48.07-5.15.47.drv
  /nix/store/k2ib0syv3myms0qyw064grbb833pvij9-opengl-drivers-32bit.drv
  /nix/store/pmazrrl8zl1hlkk77p66kwhfvbngx5xr-opengl-drivers.drv
  /nix/store/pgy926lh3d9vfc9j0713nyhnhqjlhlj1-nixos-tmpfiles.d.drv
  /nix/store/9p3ah752n3l4ivv1pp5mn9k76ar2yjik-tmpfiles.d.drv
  /nix/store/jpgv04vfpv9rlwh8p8m64qi30a6b1gdj-system-path.drv
  /nix/store/si7jmhngi256hf41sabz8ngbhj2j3l08-dbus-1.drv
  /nix/store/a27xfvqdd3hd20rrh31i5k1dk2jhmhww-unit-dbus.service.drv
  /nix/store/h7a69qfxm65wrmd9v72fhrfcb9kkg3d4-user-units.drv
  /nix/store/8wbq882q63bhz53npqn95bhxiaa0ci05-unit-systemd-fsck-.service.drv
  /nix/store/x2vrvxwqqvrz1mi709myk4papv6hixaj-unit-dbus.service.drv
  /nix/store/rcxyal8sxyg1i9aap3pb1hsr1d1bz1yr-system-units.drv
  /nix/store/35kan0lc9n9fkqkxfalrhhl8xc5yzxk4-etc.drv
  /nix/store/4kdx9shm0p8xi0mscagws13al5jszhbq-initrd-fsinfo.drv
  /nix/store/b1flxw069gkn3anj3q6wday7ahn2bvnd-linux-5.15.47-modules.drv
  /nix/store/bv7w0lha7bf3s66ig15ngwzx4224jcv9-linux-5.15.47-modules-shrunk.drv
  /nix/store/hd16ggqydhppwys69q25xvrkrcsih4wa-udhcp-script.drv
  /nix/store/isirxnfsd1lnfgh8l48a8f1z1df5id03-stage-1-init.sh.drv
  /nix/store/xw10c3xfn7b5h0nam1740rk298gcd9cn-mdadm.conf.drv
  /nix/store/jmmrm32pmvl5sxzryss8hrsb97gpwjb5-initrd-linux-5.15.47.drv
  /nix/store/pa303b5bn90f5ndwlww17sdshl3ir668-kernel-modules.drv
  /nix/store/mlb6z5bm6amv9ridrb5753g8im4xvsgv-nixos-system-doodoo-22.05.1105.f91f4c0fb60.drv
these 37 paths will be fetched (154.50 MiB download, 858.56 MiB unpacked):
  /nix/store/0x2g9crdrdfzwxzq0yw5172byhvq00fa-udev-rules
  /nix/store/16bq55hzdhmjgv1jzaywzjsrdqa4whxs-elfutils-0.187-dev
  /nix/store/1r0p8niifg8jrqfl99n9065r33429pqg-systemd-default-tmpfiles
  /nix/store/2hrxwmv8xl4wpgjna5dvypadxqzx9yqw-gcc-wrapper-11.3.0
  /nix/store/4cvr2h19dl6qxmprlzvhk0c41g7qxmir-libssh2-1.10.0-dev
  /nix/store/4rwjpcm3kzz8vzswcqm25p7c6p7aqari-keymap
  /nix/store/68bfz1a1ys6s5g5s99ri6bih9jp70i5s-nghttp2-1.47.0-dev
  /nix/store/7ishabzqr6pzlyhjxfpq3c85a31242wi-openssl-1.1.1o
  /nix/store/7r9phvkav218az7sl7q3qkyka7i0p51b-stdenv-linux
  /nix/store/89wv6zgg9kl9hm7la5sags9dibbrca56-initrd-kmod-blacklist-ubuntu
  /nix/store/8fw5ijxpfni2mxynss4w2afkc9rlg1c5-openssl-1.1.1o-bin
  /nix/store/9bb1xqvw8lnsx3iqp862l5z3palxny7b-nghttp2-1.47.0-lib
  /nix/store/a282vx84fg6jlv80cm3h0v5iclf6wmnb-python3-minimal-3.9.13
  /nix/store/a49y82yps7gcdrizl4fvx4jpxgbkbvzz-mirrors-list
  /nix/store/acijq9jwajszmf9pimjbg82jp0rz0isd-kmod-29-dev
  /nix/store/bbzgq9jnmyg9x6zwl6hk29j45549ixk9-curl-7.83.1-bin
  /nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev
  /nix/store/dyz82jrxfdw376avqiwhn1gkz329vy5p-libkrb5-1.19.3-dev
  /nix/store/i85zlicvadmijdsshzkapmbk2v4rrfsd-link-units
  /nix/store/kngcznxy7j909c19lk219bdfi999sh65-acl-2.3.1-dev
  /nix/store/kplqqczj00rvbpxm9i9c31lc7b52sk1b-nghttp2-1.47.0-bin
  /nix/store/l0nm7jbjj5prw5bk2d7qbqj7srzggny5-libffi-3.4.2
  /nix/store/l84ys45l091nfg3scckn76bmjq5gydw3-openssl-1.1.1o-dev
  /nix/store/lfbhrvk2l5xq1qljlkmb5n0ayx8rydaz-gcc-11.3.0
  /nix/store/lrw9sv4q77r848lb69dw3qlbg9w4xirh-libarchive-3.6.1-dev
  /nix/store/n393zj5673kxx1akq1vqfvx3vzf3q9y2-attr-2.5.1-dev
  /nix/store/p31d7411k4ikiv713qpdamfgg35xla76-nghttp2-1.47.0
  /nix/store/qk1ng9yi4mgvlb3r4h6s0sfy3s8fm4qn-libkrb5-1.19.3
  /nix/store/v14208w5l2rfwm7rvp06q0qccknsazk2-elfutils-0.187-bin
  /nix/store/vmcar2aiz6iywngm5bz4lhzaijs1392n-hook
  /nix/store/w0bwdjag9i0wkk3bgi5j9888jvd4hc50-busybox-1.35.0
  /nix/store/x2fw5178linbi059vi0y53ymdzgniq60-libssh2-1.10.0
  /nix/store/xkd71b97j91p1shskjwybkaqq6g4kc6c-extra-utils
  /nix/store/yfnc6akn2wr9w4dppjd76522m4614vps-nuke-references
  /nix/store/yraxkrz77319dkcihjcjmyxgwpavd6y9-curl-7.83.1
  /nix/store/yyxg2avngpsi5ap95cwblrbdnhhd3g07-curl-7.83.1-man
  /nix/store/z6b096b651a440s138vj4xq7i7xjz6d5-curl-7.83.1-dev
building '/nix/store/pa303b5bn90f5ndwlww17sdshl3ir668-kernel-modules.drv'...
building '/nix/store/jpgv04vfpv9rlwh8p8m64qi30a6b1gdj-system-path.drv'...
created 26 symlinks in user environment
kernel version is 5.15.47
created 6129 symlinks in user environment
copying path '/nix/store/kngcznxy7j909c19lk219bdfi999sh65-acl-2.3.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/n393zj5673kxx1akq1vqfvx3vzf3q9y2-attr-2.5.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w0bwdjag9i0wkk3bgi5j9888jvd4hc50-busybox-1.35.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yyxg2avngpsi5ap95cwblrbdnhhd3g07-curl-7.83.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/v14208w5l2rfwm7rvp06q0qccknsazk2-elfutils-0.187-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/xkd71b97j91p1shskjwybkaqq6g4kc6c-extra-utils' from 'https://cache.nixos.org'...
copying path '/nix/store/lfbhrvk2l5xq1qljlkmb5n0ayx8rydaz-gcc-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vmcar2aiz6iywngm5bz4lhzaijs1392n-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/2hrxwmv8xl4wpgjna5dvypadxqzx9yqw-gcc-wrapper-11.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/16bq55hzdhmjgv1jzaywzjsrdqa4whxs-elfutils-0.187-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/89wv6zgg9kl9hm7la5sags9dibbrca56-initrd-kmod-blacklist-ubuntu' from 'https://cache.nixos.org'...
copying path '/nix/store/4rwjpcm3kzz8vzswcqm25p7c6p7aqari-keymap' from 'https://cache.nixos.org'...
copying path '/nix/store/acijq9jwajszmf9pimjbg82jp0rz0isd-kmod-29-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lrw9sv4q77r848lb69dw3qlbg9w4xirh-libarchive-3.6.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l0nm7jbjj5prw5bk2d7qbqj7srzggny5-libffi-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qk1ng9yi4mgvlb3r4h6s0sfy3s8fm4qn-libkrb5-1.19.3' from 'https://cache.nixos.org'...
copying path '/nix/store/i85zlicvadmijdsshzkapmbk2v4rrfsd-link-units' from 'https://cache.nixos.org'...
copying path '/nix/store/dyz82jrxfdw376avqiwhn1gkz329vy5p-libkrb5-1.19.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/a49y82yps7gcdrizl4fvx4jpxgbkbvzz-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/p31d7411k4ikiv713qpdamfgg35xla76-nghttp2-1.47.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kplqqczj00rvbpxm9i9c31lc7b52sk1b-nghttp2-1.47.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/9bb1xqvw8lnsx3iqp862l5z3palxny7b-nghttp2-1.47.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yfnc6akn2wr9w4dppjd76522m4614vps-nuke-references' from 'https://cache.nixos.org'...
copying path '/nix/store/68bfz1a1ys6s5g5s99ri6bih9jp70i5s-nghttp2-1.47.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7ishabzqr6pzlyhjxfpq3c85a31242wi-openssl-1.1.1o' from 'https://cache.nixos.org'...
copying path '/nix/store/a282vx84fg6jlv80cm3h0v5iclf6wmnb-python3-minimal-3.9.13' from 'https://cache.nixos.org'...
copying path '/nix/store/x2fw5178linbi059vi0y53ymdzgniq60-libssh2-1.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/yraxkrz77319dkcihjcjmyxgwpavd6y9-curl-7.83.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4cvr2h19dl6qxmprlzvhk0c41g7qxmir-libssh2-1.10.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bbzgq9jnmyg9x6zwl6hk29j45549ixk9-curl-7.83.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/8fw5ijxpfni2mxynss4w2afkc9rlg1c5-openssl-1.1.1o-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/7r9phvkav218az7sl7q3qkyka7i0p51b-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/l84ys45l091nfg3scckn76bmjq5gydw3-openssl-1.1.1o-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1r0p8niifg8jrqfl99n9065r33429pqg-systemd-default-tmpfiles' from 'https://cache.nixos.org'...
copying path '/nix/store/z6b096b651a440s138vj4xq7i7xjz6d5-curl-7.83.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0x2g9crdrdfzwxzq0yw5172byhvq00fa-udev-rules' from 'https://cache.nixos.org'...
building '/nix/store/064kgrc5cwjn1228a2qpj8dd20d4cg16-NVIDIA-Linux-x86_64-515.48.07.run.drv'...

trying https://us.download.nvidia.com/XFree86/Linux-x86_64/515.48.07/NVIDIA-Linux-x86_64-515.48.07.run
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/si7jmhngi256hf41sabz8ngbhj2j3l08-dbus-1.drv'...
building '/nix/store/4kdx9shm0p8xi0mscagws13al5jszhbq-initrd-fsinfo.drv'...
building '/nix/store/xw10c3xfn7b5h0nam1740rk298gcd9cn-mdadm.conf.drv'...
building '/nix/store/hd16ggqydhppwys69q25xvrkrcsih4wa-udhcp-script.drv'...
building '/nix/store/a27xfvqdd3hd20rrh31i5k1dk2jhmhww-unit-dbus.service.drv'...
100  343M  100  343M    0     0  86.3M      0  0:00:03  0:00:03 --:--:-- 86.3M
building '/nix/store/x2vrvxwqqvrz1mi709myk4papv6hixaj-unit-dbus.service.drv'...
building '/nix/store/avxbrgbyf28950zq5vx5q615fic7rrmw-nvidia-x11-515.48.07-5.15.47.drv'...
building '/nix/store/8wbq882q63bhz53npqn95bhxiaa0ci05-unit-systemd-fsck-.service.drv'...
unpacking sources
Creating directory NVIDIA-Linux-x86_64-515.48.07
building '/nix/store/h7a69qfxm65wrmd9v72fhrfcb9kkg3d4-user-units.drv'...
building '/nix/store/rcxyal8sxyg1i9aap3pb1hsr1d1bz1yr-system-units.drv'...
Verifying archive integrity... OK
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 515.48.07................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
source root is NVIDIA-Linux-x86_64-515.48.07
setting SOURCE_DATE_EPOCH to timestamp 1653625931 of file NVIDIA-Linux-x86_64-515.48.07/nvidia-bug-report.sh
unpackPhase completed in 30 seconds
patching sources
configuring
no configure script, doing nothing
building
Building linux driver against kernel: /nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev
make[1]: Entering directory '/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source'
make[2]: Entering directory '/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/build'
  SYMLINK /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-kernel.o
  SYMLINK /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset/nv-modeset-kernel.o
 CONFTEST: hash__remap_4k_pfn
 CONFTEST: set_pages_uc
 CONFTEST: list_is_first
 CONFTEST: set_memory_uc
 CONFTEST: set_memory_array_uc
 CONFTEST: set_pages_array_uc
 CONFTEST: ioremap_cache
 CONFTEST: ioremap_wc
 CONFTEST: sg_alloc_table
 CONFTEST: pci_get_domain_bus_and_slot
 CONFTEST: get_num_physpages
 CONFTEST: efi_enabled
 CONFTEST: pde_data
 CONFTEST: proc_remove
 CONFTEST: pm_vt_switch_required
 CONFTEST: xen_ioemu_inject_msi
 CONFTEST: phys_to_dma
 CONFTEST: get_dma_ops
 CONFTEST: dma_attr_macros
 CONFTEST: dma_map_page_attrs
 CONFTEST: write_cr4
 CONFTEST: of_get_property
 CONFTEST: of_find_node_by_phandle
 CONFTEST: of_node_to_nid
 CONFTEST: pnv_pci_get_npu_dev
 CONFTEST: of_get_ibm_chip_id
 CONFTEST: pci_bus_address
 CONFTEST: pci_stop_and_remove_bus_device
 CONFTEST: pci_remove_bus_device
 CONFTEST: register_cpu_notifier
 CONFTEST: cpuhp_setup_state
 CONFTEST: dma_map_resource
 CONFTEST: get_backlight_device_by_name
 CONFTEST: timer_setup
 CONFTEST: pci_enable_msix_range
 CONFTEST: kernel_read_has_pointer_pos_arg
 CONFTEST: kernel_write
 CONFTEST: kthread_create_on_node
 CONFTEST: of_find_matching_node
 CONFTEST: dev_is_pci
 CONFTEST: dma_direct_map_resource
 CONFTEST: tegra_get_platform
 CONFTEST: tegra_bpmp_send_receive
 CONFTEST: flush_cache_all
 CONFTEST: vmf_insert_pfn
 CONFTEST: jiffies_to_timespec
 CONFTEST: ktime_get_raw_ts64
 CONFTEST: ktime_get_real_ts64
 CONFTEST: full_name_hash
 CONFTEST: hlist_for_each_entry
 CONFTEST: pci_enable_atomic_ops_to_root
 CONFTEST: vga_tryget
 CONFTEST: pgprot_decrypted
 CONFTEST: cc_mkdec
 CONFTEST: iterate_fd
 CONFTEST: seq_read_iter
 CONFTEST: sg_page_iter_page
 CONFTEST: unsafe_follow_pfn
 CONFTEST: drm_gem_object_get
 CONFTEST: drm_gem_object_put_unlocked
 CONFTEST: set_close_on_exec
 CONFTEST: add_memory_driver_managed
 CONFTEST: device_property_read_u64
 CONFTEST: devm_of_platform_populate
 CONFTEST: of_dma_configure
 CONFTEST: of_property_count_elems_of_size
 CONFTEST: of_property_read_variable_u8_array
 CONFTEST: i2c_new_client_device
 CONFTEST: i2c_unregister_device
 CONFTEST: of_get_named_gpio
 CONFTEST: devm_gpio_request_one
 CONFTEST: gpio_direction_input
 CONFTEST: gpio_direction_output
 CONFTEST: gpio_get_value
 CONFTEST: gpio_set_value
 CONFTEST: gpio_to_irq
 CONFTEST: icc_get
 CONFTEST: icc_put
 CONFTEST: icc_set_bw
 CONFTEST: dma_buf_export_args
 CONFTEST: dma_buf_ops_has_kmap
 CONFTEST: dma_buf_ops_has_kmap_atomic
 CONFTEST: dma_buf_ops_has_map
 CONFTEST: dma_buf_ops_has_map_atomic
 CONFTEST: dma_buf_has_dynamic_attachment
 CONFTEST: dma_buf_attachment_has_peer2peer
 CONFTEST: dma_set_mask_and_coherent
 CONFTEST: acpi_bus_get_device
 CONFTEST: address_space_init_once
 CONFTEST: vzalloc
 CONFTEST: wait_on_bit_lock_argument_count
 CONFTEST: bitmap_clear
 CONFTEST: usleep_range
 CONFTEST: radix_tree_empty
 CONFTEST: radix_tree_replace_slot
 CONFTEST: pnv_npu2_init_context
 CONFTEST: cpumask_of_node
 CONFTEST: ioasid_get
 CONFTEST: migrate_vma_setup
 CONFTEST: drm_dev_unref
 CONFTEST: drm_reinit_primary_mode_group
 CONFTEST: get_user_pages_remote
 CONFTEST: get_user_pages
 CONFTEST: drm_gem_object_lookup
 CONFTEST: drm_atomic_state_ref_counting
 CONFTEST: drm_driver_has_gem_prime_res_obj
 CONFTEST: drm_atomic_helper_connector_dpms
 CONFTEST: drm_connector_funcs_have_mode_in_name
 CONFTEST: drm_framebuffer_get
 CONFTEST: drm_dev_put
 CONFTEST: drm_format_num_planes
 CONFTEST: drm_connector_for_each_possible_encoder
 CONFTEST: drm_rotation_available
 CONFTEST: drm_vma_offset_exact_lookup_locked
 CONFTEST: nvhost_dma_fence_unpack
 CONFTEST: is_export_symbol_gpl_of_node_to_nid
 CONFTEST: is_export_symbol_gpl_sme_active
 CONFTEST: is_export_symbol_present_swiotlb_map_sg_attrs
 CONFTEST: is_export_symbol_present_swiotlb_dma_ops
 CONFTEST: is_export_symbol_present___close_fd
 CONFTEST: is_export_symbol_present_close_fd
 CONFTEST: is_export_symbol_present_get_unused_fd
 CONFTEST: is_export_symbol_present_get_unused_fd_flags
 CONFTEST: is_export_symbol_present_nvhost_get_default_device
 CONFTEST: is_export_symbol_present_nvhost_syncpt_unit_interface_get_byte_offset
 CONFTEST: is_export_symbol_present_nvhost_syncpt_unit_interface_get_aperture
 CONFTEST: is_export_symbol_present_tegra_dce_register_ipc_client
 CONFTEST: is_export_symbol_present_tegra_dce_unregister_ipc_client
 CONFTEST: is_export_symbol_present_tegra_dce_client_ipc_send_recv
 CONFTEST: is_export_symbol_present_dram_clk_to_mc_clk
 CONFTEST: is_export_symbol_present_get_dram_num_channels
 CONFTEST: is_export_symbol_present_tegra_dram_types
 CONFTEST: is_export_symbol_present_pxm_to_node
 CONFTEST: is_export_symbol_present_int_active_memcg
 CONFTEST: is_export_symbol_present_kthread_create_on_node
 CONFTEST: file_operations
 CONFTEST: kuid_t
 CONFTEST: dma_ops
 CONFTEST: swiotlb_dma_ops
 CONFTEST: noncoherent_swiotlb_dma_ops
 CONFTEST: vm_fault_has_address
 CONFTEST: vm_insert_pfn_prot
 CONFTEST: vmf_insert_pfn_prot
 CONFTEST: vm_ops_fault_removed_vma_arg
 CONFTEST: vmbus_channel_has_ringbuffer_page
 CONFTEST: device_driver_of_match_table
 CONFTEST: device_of_node
 CONFTEST: node_states_n_memory
 CONFTEST: kmem_cache_has_kobj_remove_work
 CONFTEST: sysfs_slab_unlink
 CONFTEST: proc_ops
 CONFTEST: timespec64
 CONFTEST: vmalloc_has_pgprot_t_arg
 CONFTEST: mm_has_mmap_lock
 CONFTEST: pci_channel_state
 CONFTEST: pci_dev_has_ats_enabled
 CONFTEST: mt_device_gre
 CONFTEST: remove_memory_has_nid_arg
 CONFTEST: add_memory_driver_managed_has_mhp_flags_arg
 CONFTEST: address_space
 CONFTEST: backing_dev_info
 CONFTEST: mm_context_t
 CONFTEST: vm_fault_t
 CONFTEST: mmu_notifier_ops_invalidate_range
 CONFTEST: migrate_vma_added_flags
 CONFTEST: make_device_exclusive_range
 CONFTEST: drm_bus_present
 CONFTEST: drm_bus_has_bus_type
 CONFTEST: drm_bus_has_get_irq
 CONFTEST: drm_bus_has_get_name
 CONFTEST: drm_driver_has_device_list
 CONFTEST: drm_driver_has_legacy_dev_list
 CONFTEST: drm_driver_has_set_busid
 CONFTEST: drm_crtc_state_has_connectors_changed
 CONFTEST: drm_init_function_args
 CONFTEST: drm_helper_mode_fill_fb_struct
 CONFTEST: drm_master_drop_has_from_release_arg
 CONFTEST: drm_driver_unload_has_int_return_type
 CONFTEST: drm_atomic_helper_crtc_destroy_state_has_crtc_arg
 CONFTEST: drm_atomic_helper_plane_destroy_state_has_plane_arg
 CONFTEST: drm_mode_object_find_has_file_priv_arg
 CONFTEST: dma_buf_owner
 CONFTEST: drm_connector_list_iter
 CONFTEST: drm_atomic_helper_swap_state_has_stall_arg
 CONFTEST: drm_driver_prime_flag_present
 CONFTEST: drm_gem_object_has_resv
 CONFTEST: drm_crtc_state_has_async_flip
 CONFTEST: drm_crtc_state_has_pageflip_flags
 CONFTEST: drm_format_modifiers_present
 CONFTEST: drm_vma_node_is_allowed_has_tag_arg
 CONFTEST: drm_vma_offset_node_has_readonly
 CONFTEST: drm_display_mode_has_vrefresh
 CONFTEST: drm_driver_master_set_has_int_return_type
 CONFTEST: drm_driver_has_gem_free_object
 CONFTEST: drm_prime_pages_to_sg_has_drm_device_arg
 CONFTEST: drm_driver_has_gem_prime_callbacks
 CONFTEST: drm_crtc_atomic_check_has_atomic_state_arg
 CONFTEST: drm_gem_object_vmap_has_map_arg
 CONFTEST: drm_plane_atomic_check_has_atomic_state_arg
 CONFTEST: drm_device_has_pdev
 CONFTEST: drm_crtc_state_has_no_vblank
 CONFTEST: drm_mode_config_has_allow_fb_modifiers
 CONFTEST: dma_resv_add_fence
 CONFTEST: dma_resv_reserve_fences
 CONFTEST: reservation_object_reserve_shared_has_num_fences_arg
 CONFTEST: dom0_kernel_present
 CONFTEST: nvidia_vgpu_kvm_build
 CONFTEST: nvidia_grid_build
 CONFTEST: nvidia_grid_csp_build
 CONFTEST: pm_runtime_available
 CONFTEST: pci_class_multimedia_hd_audio
 CONFTEST: drm_available
 CONFTEST: drm_atomic_available
 CONFTEST: is_export_symbol_gpl_refcount_inc
 CONFTEST: is_export_symbol_gpl_refcount_dec_and_test
 CONFTEST: drm_alpha_blending_available
 CONFTEST: ib_peer_memory_symbols
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-pci.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-dmabuf.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-acpi.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-cray.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-dma.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-i2c.o
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-dma.c: In function 'nv_dma_use_map_resource':
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-dma.c:783:5: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  783 |     const struct dma_map_ops *ops = get_dma_ops(dma_dev->dev);
      |     ^~~~~
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-mmap.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-p2p.o
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-mmap.c: In function 'nv_encode_caching':
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-mmap.c:343:16: warning: this statement may fall through [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-fallthrough=-Wimplicit-fallthrough=8;;]
  343 |             if (NV_ALLOW_CACHING(memory_type))
      |                ^
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-mmap.c:346:9: note: here
  346 |         default:
      |         ^~~~~~~
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-pat.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-procfs.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-procfs-utils.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-usermap.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-vm.o
In file included from /nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source/include/linux/kernel.h:16,
                 from /nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source/include/linux/list.h:9,
                 from /nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source/include/linux/preempt.h:11,
                 from /nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source/include/linux/spinlock.h:55,
                 from /build/NVIDIA-Linux-x86_64-515.48.07/kernel/common/inc/nv-lock.h:29,
                 from /build/NVIDIA-Linux-x86_64-515.48.07/kernel/common/inc/nv-linux.h:32,
                 from /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-vm.c:26:
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-vm.c: In function 'nv_get_max_sysmem_address':
/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source/include/linux/minmax.h:20:35: warning: comparison of distinct pointer types lacks a cast
   20 |         (!!(sizeof((typeof(x) *)1 == (typeof(y) *)1)))
      |                                   ^~
/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source/include/linux/minmax.h:26:18: note: in expansion of macro '__typecheck'
   26 |                 (__typecheck(x, y) && __no_side_effects(x, y))
      |                  ^~~~~~~~~~~
/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source/include/linux/minmax.h:36:31: note: in expansion of macro '__safe_cmp'
   36 |         __builtin_choose_expr(__safe_cmp(x, y), \
      |                               ^~~~~~~~~~
/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source/include/linux/minmax.h:52:25: note: in expansion of macro '__careful_cmp'
   52 | #define max(x, y)       __careful_cmp(x, y, >)
      |                         ^~~~~~~~~~~~~
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-vm.c:225:26: note: in expansion of macro 'max'
  225 |         global_max_pfn = max(global_max_pfn, node_end_pfn(node_id));
      |                          ^~~
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-vtophys.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-interface.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-mlock.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-pci.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-registry.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-usermap.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-modeset-interface.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-pci-table.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-kthread-q.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-memdbg.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-ibmnpu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-report-err.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-rsync.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-msi.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-caps.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-frontend.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv_uvm_interface.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nvlink_linux.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nvlink_caps.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/linux_nvswitch.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/procfs_nvswitch.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/i2c_nvswitch.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_common.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_linux.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/nvstatus.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/nvCpuUuid.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/nv-kthread-q.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/nv-kthread-q-selftest.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_tools.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_global.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_gpu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_gpu_isr.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_procfs.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_va_space.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_va_space_mm.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_gpu_semaphore.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_mem.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_rm_mem.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_channel.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_lock.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_hal.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_range_tree.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_rb_tree.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_range_allocator.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_va_range.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_va_policy.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_va_block.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_range_group.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_gpu_replayable_faults.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_gpu_non_replayable_faults.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_gpu_access_counters.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_events.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_module.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_mmu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pte_batch.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_tlb_batch.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_push.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pushbuffer.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_thread_context.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_tracker.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_maxwell.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_maxwell_host.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_maxwell_ce.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_maxwell_mmu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_maxwell_fault_buffer.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_maxwell_access_counter_buffer.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pascal.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pascal_ce.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pascal_host.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pascal_mmu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pascal_fault_buffer.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_volta_host.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_volta_mmu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_volta.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_volta_fault_buffer.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_volta_access_counter_buffer.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_turing.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_turing_access_counter_buffer.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_turing_fault_buffer.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_turing_mmu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_turing_host.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_ampere.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_ampere_ce.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_ampere_host.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_ampere_mmu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_policy.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_utils.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_kvmalloc.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pmm_sysmem.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pmm_gpu.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_migrate.o
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pmm_gpu.c: In function 'uvm_pmm_gpu_alloc_kernel':
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pmm_gpu.c:645:16: warning: unused variable 'gpu' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
  645 |     uvm_gpu_t *gpu = uvm_pmm_to_gpu(pmm);
      |                ^~~
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_populate_pageable.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_migrate_pageable.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_map_external.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_user_channel.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_hmm.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_heuristics.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_thrashing.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_prefetch.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_ats.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_ats_ibm.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_ats_faults.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_test_rng.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_range_tree_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_range_allocator_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_gpu_semaphore_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_hmm_sanity_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_mem_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_rm_mem_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_page_tree_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_tracker_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_push_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_channel_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_ce_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_host_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_lock_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_utils_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_kvmalloc_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pmm_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_pmm_sysmem_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_events_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_perf_module_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_get_rm_ptes_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_fault_buffer_flush_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_peer_identity_mappings_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_va_block_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_range_group_tree_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_thread_context_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm/uvm_rb_tree_test.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset/nvidia-modeset-linux.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset/nv-kthread-q.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-drv.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-utils.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-encoder.o
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c: In function 'cursor_plane_req_config_update':
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c:88:32: warning: unused variable 'nv_drm_plane_state' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
   88 |     struct nv_drm_plane_state *nv_drm_plane_state =
      |                                ^~~~~~~~~~~~~~~~~~
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c:87:27: warning: unused variable 'nv_dev' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
   87 |     struct nv_drm_device *nv_dev = to_nv_device(plane->dev);
      |                           ^~~~~~
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c: In function 'plane_req_config_update':
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c:189:9: warning: unused variable 'ret' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
  189 |     int ret = 0;
      |         ^~~
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c: In function 'nv_drm_plane_atomic_set_property':
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c:504:32: warning: unused variable 'nv_drm_plane_state' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
  504 |     struct nv_drm_plane_state *nv_drm_plane_state =
      |                                ^~~~~~~~~~~~~~~~~~
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c: In function 'nv_drm_enumerate_crtcs_and_planes':
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-crtc.c:1148:13: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
 1148 |             struct drm_plane *overlay_plane =
      |             ^~~~~~
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-connector.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-gem.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-fb.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-modeset.o
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-modeset.c: In function '__will_generate_flip_event':
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-modeset.c:98:10: warning: unused variable 'overlay_event' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
   98 |     bool overlay_event = false;
      |          ^~~~~~~~~~~~~
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-modeset.c:97:10: warning: unused variable 'primary_event' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
   97 |     bool primary_event = false;
      |          ^~~~~~~~~~~~~
/build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-modeset.c:96:23: warning: unused variable 'primary_plane' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-variable-Wunused-variable8;;]
   96 |     struct drm_plane *primary_plane = crtc->primary;
      |                       ^~~~~~~~~~~~~
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-prime-fence.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-linux.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-helper.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nv-pci-table.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-gem-nvkms-memory.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-gem-user-memory.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-gem-dma-buf.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm/nvidia-drm-format.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-peermem/nvidia-peermem.o
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia.o
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm.o
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset.o
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm.o
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-peermem.o
ld -r -o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-interface.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-pci.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-dmabuf.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-acpi.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-cray.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-dma.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-i2c.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-mmap.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-p2p.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-pat.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-procfs.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-procfs-utils.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-usermap.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-vm.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-vtophys.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-interface.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-mlock.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-pci.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-registry.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/os-usermap.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-modeset-interface.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-pci-table.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-kthread-q.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-memdbg.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-ibmnpu.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-report-err.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-rsync.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-msi.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-caps.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv-frontend.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nv_uvm_interface.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nvlink_linux.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/nvlink_caps.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/linux_nvswitch.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/procfs_nvswitch.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia/i2c_nvswitch.o
ld -r -o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset/nv-modeset-interface.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset/nvidia-modeset-linux.o /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset/nv-kthread-q.o
  MODPOST /build/NVIDIA-Linux-x86_64-515.48.07/kernel/Module.symvers
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm.mod.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset.mod.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-peermem.mod.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm.mod.o
  CC [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia.mod.o
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm.ko
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset.ko
  BTF [M] /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset.ko
Skipping BTF generation for /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-modeset.ko due to unavailability of vmlinux
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-peermem.ko
  BTF [M] /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm.ko
Skipping BTF generation for /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-drm.ko due to unavailability of vmlinux
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm.ko
  BTF [M] /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-peermem.ko
Skipping BTF generation for /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-peermem.ko due to unavailability of vmlinux
  LD [M]  /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia.ko
  BTF [M] /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm.ko
Skipping BTF generation for /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia-uvm.ko due to unavailability of vmlinux
  BTF [M] /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia.ko
Skipping BTF generation for /build/NVIDIA-Linux-x86_64-515.48.07/kernel/nvidia.ko due to unavailability of vmlinux
make[2]: Leaving directory '/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/build'
make[1]: Leaving directory '/nix/store/c8pkbwbxkp5cyf6yb0yqzg6s7mwfskfc-linux-5.15.47-dev/lib/modules/5.15.47/source'
buildPhase completed in 2 minutes 15 seconds
installing
post-installation fixup
rewriting symlink /nix/store/v32na9d2ry9hqv61k8dissi2q886jw3w-nvidia-x11-515.48.07-5.15.47/lib/gbm/nvidia-drm_gbm.so to be relative to /nix/store/v32na9d2ry9hqv61k8dissi2q886jw3w-nvidia-x11-515.48.07-5.15.47
patching script interpreter paths in /nix/store/v32na9d2ry9hqv61k8dissi2q886jw3w-nvidia-x11-515.48.07-5.15.47
/nix/store/v32na9d2ry9hqv61k8dissi2q886jw3w-nvidia-x11-515.48.07-5.15.47/bin/nvidia-sleep.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/40iwnlr30ykqm5ynm0bbk6bsjjc750ad-bash-5.1-p16/bin/bash"
/nix/store/v32na9d2ry9hqv61k8dissi2q886jw3w-nvidia-x11-515.48.07-5.15.47/lib/systemd/system-sleep/nvidia: interpreter directive changed from "#!/bin/sh" to "/nix/store/40iwnlr30ykqm5ynm0bbk6bsjjc750ad-bash-5.1-p16/bin/sh"
checking for references to /build/ in /nix/store/v32na9d2ry9hqv61k8dissi2q886jw3w-nvidia-x11-515.48.07-5.15.47...
rewriting symlink /nix/store/phz2wysjg6qpashfni73l3hwy72ks9si-nvidia-x11-515.48.07-5.15.47-lib32/lib/gbm/nvidia-drm_gbm.so to be relative to /nix/store/phz2wysjg6qpashfni73l3hwy72ks9si-nvidia-x11-515.48.07-5.15.47-lib32
patching script interpreter paths in /nix/store/phz2wysjg6qpashfni73l3hwy72ks9si-nvidia-x11-515.48.07-5.15.47-lib32
checking for references to /build/ in /nix/store/phz2wysjg6qpashfni73l3hwy72ks9si-nvidia-x11-515.48.07-5.15.47-lib32...
gzipping man pages under /nix/store/vyn8qx5vbv2b57fr5471wr7f9z8kr7i0-nvidia-x11-515.48.07-5.15.47-bin/share/man/
patching script interpreter paths in /nix/store/vyn8qx5vbv2b57fr5471wr7f9z8kr7i0-nvidia-x11-515.48.07-5.15.47-bin
checking for references to /build/ in /nix/store/vyn8qx5vbv2b57fr5471wr7f9z8kr7i0-nvidia-x11-515.48.07-5.15.47-bin...
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
error: derivation '/nix/store/b1flxw069gkn3anj3q6wday7ahn2bvnd-linux-5.15.47-modules.drv' requires non-existent output 'bin' from input derivation '/nix/store/avxbrgbyf28950zq5vx5q615fic7rrmw-nvidia-x11-515.48.07-5.15.47.drv'

skainswo in doodoo in ~ took 3m28s 
❯ 
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.1105.f91f4c0fb60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nix-ld, nixos-22.05-small"`
 - channels(skainswo): `"home-manager, nixpkgs-unstable-22.05pre343295.adf7f03d3bf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178653
