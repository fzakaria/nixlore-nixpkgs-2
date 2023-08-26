From: "NiceGuyIT" <NiceGuyIT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartctl_exporter ignores nvme devices by default
Date: Sat, 26 Aug 2023 20:28:11 +0000
Message-ID: <210041.c1694496076@nixpkgs.nixlore.dev>
In-Reply-To: <210041@nixpkgs.nixlore.dev>
References: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041#issuecomment-1694496076
X-GitHub-Login: NiceGuyIT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @robryk, the latest version of `smartctl_exporter` identifies NVMe drives.

```text
$ xh --body :19633/metrics | rg nvme
smartctl_device{ata_additional_product_id="unknown",ata_version="",device="nvme0",firmware_version="001C",form_factor="",interface="nvme",model_family="unknown",model_name="INTEL SSDPEKKW512G8",protocol="NVMe",sata_version="",serial_number="BTHH807006AA512D"} 1
smartctl_device_available_spare{device="nvme0"} 100
smartctl_device_available_spare_threshold{device="nvme0"} 10
smartctl_device_block_size{blocks_type="logical",device="nvme0"} 512
smartctl_device_block_size{blocks_type="physical",device="nvme0"} 0
smartctl_device_bytes_read{device="nvme0"} 6.1971011072e+13
smartctl_device_bytes_written{device="nvme0"} 2.9831524352e+13
smartctl_device_capacity_blocks{device="nvme0"} 1.000215216e+09
smartctl_device_capacity_bytes{device="nvme0"} 5.12110190592e+11
smartctl_device_critical_warning{device="nvme0"} 0
smartctl_device_interface_speed{device="nvme0",speed_type="current"} 0
smartctl_device_interface_speed{device="nvme0",speed_type="max"} 0
smartctl_device_media_errors{device="nvme0"} 0
smartctl_device_num_err_log_entries{device="nvme0"} 0
smartctl_device_percentage_used{device="nvme0"} 9
smartctl_device_power_cycle_count{device="nvme0"} 53
smartctl_device_power_on_seconds{device="nvme0"} 1.572588e+08
smartctl_device_smart_status{device="nvme0"} 1
smartctl_device_smartctl_exit_status{device="nvme0"} 0
smartctl_device_temperature{device="nvme0",temperature_type="current"} 41
# HELP smartctl_device_total_capacity_bytes NVMe device capacity bytes (only for devices with multiple NVMe namespaces)
smartctl_device_total_capacity_bytes{device="nvme0"} 0
```

However, it does need to be run by root. A little Googling lead me to [Why smartctl could not be run without root](https://medium.com/opsops/why-smartctl-could-not-be-run-without-root-7ea0583b1323). They concluded root was required and they went so far as to open an issue with smartmontools. After digging through the smartmontools tickets, I found the ticket the blogger opened.

[RFE: add O_RDRW mode for sat/scsi/ata devices](https://www.smartmontools.org/ticket/1064)

> According to function `blk_verify_command()` from current kernel sources (see [​block/scsi_ioctl.c](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/block/scsi_ioctl.c)), O_RDONLY or O_RDWR make no difference if device was opened as root (or with CAP_SYS_RAWIO).
> 
> The SCSI commands listed in function `blk_set_cmd_filter_defaults()` show that some of the `smartctl -d scsi` functionality might work with O_RDONLY for non-root users. Some more might work with O_RDWR.
>
> But `smartctl -d sat` (to access SATA devices) won't work at all because the SCSI commands ATA_12 and ATA_16 (see [​scsi_proto.h](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/include/scsi/scsi_proto.h)) are **always blocked for non-root users**.
