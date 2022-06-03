From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CPU frequency governor selection in nixos-generate-config.pl is flawed.
Date: Fri, 03 Jun 2022 08:10:29 +0000
Message-ID: <176073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176073
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Under certain circumstances, the [CPU frequency governor selection in nixos-generate-config.pl](https://github.com/NixOS/nixpkgs/blob/5484747916a9feffa726260d6a0657009e83ec00/nixos/modules/installer/tools/nixos-generate-config.pl#L102) is flawed. It will select `"powersave"` even if `"ondemand"` is available. The result depends on the order of entries in `/sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors`
This seems to be some special Perl behaviour. I'm not proficient in Perl, but I managed to reduce this to a standalone example.

### Steps To Reproduce

I made a minimal Perl script that demonstrates that ordering matters:
```
#! @perl@

# original:
# my $governors = read_file("/sys/devices/system/cpu/cpu0/cpufreq/scaling_available_governors");

#my $governors = ("ondemand", "schedutil", "powersave");  # yields powersave
my $governors = ("schedutil", "powersave", "ondemand");  # yields ondemand

my @desired_governors = ("ondemand", "powersave");
my $e;

foreach $e (@desired_governors) {
    if (index($governors, $e) != -1) {
        last if print STDOUT $e;
    }
}
```
### Expected behavior

The above snipped should always return `"ondemand"`, independent of the ordering in `$governors` (and as such select the right governor for the hardware config.)

### Additional context

I was wondering why one machine was sluggish and the CPU freq was stuck at 800MHz.`powersave` should not be selecting without putting a comment in configuration nix that demonstrates how to set this to a different value.

- maybe we should also include `schedutil` in the candidate list before falling back to `powersave`
- the comment about Sandy Bridge is incorrect, on i7-2620M I am able to use `"ondemand"` and frequency scales as expected.
- newer Intel CPUs indeed may have only `powersave` and `performance`, but they will usually be controlled via `intel_pstate`

### Notify maintainers

### Metadata

Iirc the affected system was set up with 20.03 or 20.09, but the relevant parts of the script haven't change since before I started using NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176073
