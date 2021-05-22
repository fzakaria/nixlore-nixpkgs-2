From: "alsoijw" <alsoijw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Memory leaks after suspend
Date: Sat, 22 May 2021 15:52:52 +0000
Message-ID: <124040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124040
X-GitHub-Login: alsoijw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After almost each suspend memory usage increasing on some value from some hundreds Mb to couple Gb. This usage doesn't reduced even after closing all programs and become to half ram. When percent of free ram is insufficient, it start swap using and slowing system.

**To Reproduce**
Steps to reproduce the behavior:
1.
```
$ free -h #0
              total        used        free      shared  buff/cache   available
Mem:           13Gi       9,6Gi       846Mi       619Mi       3,3Gi       3,2Gi
Swap:          10Gi       1,6Gi       8,7Gi
```
2. `systemctl suspend`
3.
```$  free -h #1
              total        used        free      shared  buff/cache   available
Mem:           13Gi        10Gi       318Mi       618Mi       2,9Gi       2,4Gi
Swap:          10Gi       1,6Gi       8,7Gi
```
**Expected behavior**
Memory usage shouldn't grow so much and cache must be freed by yourself, without any additional actions from user.

**Additional context**
Even if there are no running applications at the time of falling asleep, memory consumption still increases. In order to return it to normal, you need to close all applications and run `sync; echo 2 > /proc/sys/vm/drop_caches`. I wrote a script to analyze which buffer increases after sleep.
```ruby
#!/usr/bin/env ruby

def read_f name
  File.read(name).gsub!(/ +/, ' ').split("\n").map { |i| i.split ' ' }[2..-1]
end

before = read_f ARGV[0]
after = read_f ARGV[1]
before.map.with_index do |v, i|
  puts v.join("\t"), after[i].join("\t"), "---" if v[2].to_i * v[3].to_i < after[i][2].to_i *  after[i][3].to_i
end
```
This program outputs values that have increased since waking up from sleep.
```
# cat /proc/slabinfo > 1
...
[root@nixos:~]#  ./1.rb 1 2
nf_conntrack	475	475	320	25	2	:	tunables	0	0	0	:	slabdata	19	19	0
nf_conntrack	500	500	320	25	2	:	tunables	0	0	0	:	slabdata	20	20	0
---
TCPv6	91	91	2432	13	8	:	tunables	0	0	0	:	slabdata	7	7	0
TCPv6	104	104	2432	13	8	:	tunables	0	0	0	:	slabdata	8	8	0
---
dmaengine-unmap-16	4192	5544	192	21	1	:	tunables	0	0	0	:	slabdata	264	264	0
dmaengine-unmap-16	3941	5775	192	21	1	:	tunables	0	0	0	:	slabdata	275	275	0
---
proc_dir_entry	1827	1827	192	21	1	:	tunables	0	0	0	:	slabdata	87	87	0
proc_dir_entry	1974	1974	192	21	1	:	tunables	0	0	0	:	slabdata	94	94	0
---
proc_inode_cache	855	1392	672	24	4	:	tunables	0	0	0	:	slabdata	58	58	0
proc_inode_cache	2223	2952	672	24	4	:	tunables	0	0	0	:	slabdata	123	123	0
---

[root@nixos:~]#  ./1.rb 3 4
proc_inode_cache	1271	1632	672	24	4	:	tunables	0	0	0	:	slabdata	68	68	0
proc_inode_cache	992	1896	672	24	4	:	tunables	0	0	0	:	slabdata	79	79	0
---
Acpi-Parse	2198	2263	56	73	1	:	tunables	0	0	0	:	slabdata	31	31	0
Acpi-Parse	2336	2336	56	73	1	:	tunables	0	0	0	:	slabdata	32	32	0
---
radix_tree_node	53741	53844	584	28	4	:	tunables	0	0	0	:	slabdata	1923	1923	0
radix_tree_node	52869	54684	584	28	4	:	tunables	0	0	0	:	slabdata	1953	1953	0
---

[root@nixos:~]#  ./1.rb 5 6
nf_conntrack	500	500	320	25	2	:	tunables	0	0	0	:	slabdata	20	20	0
nf_conntrack	575	575	320	25	2	:	tunables	0	0	0	:	slabdata	23	23	0
---
proc_inode_cache	701	1344	672	24	4	:	tunables	0	0	0	:	slabdata	56	56	0
proc_inode_cache	1367	1656	672	24	4	:	tunables	0	0	0	:	slabdata	69	69	0
---
kernfs_node_cache	59363	60640	128	32	1	:	tunables	0	0	0	:	slabdata	1895	1895	0
kernfs_node_cache	60154	61696	128	32	1	:	tunables	0	0	0	:	slabdata	1928	1928	0
---
vm_area_struct	72175	74780	200	20	1	:	tunables	0	0	0	:	slabdata	3739	3739	0
vm_area_struct	72450	74900	200	20	1	:	tunables	0	0	0	:	slabdata	3745	3745	0
---
trace_event_file	9614	9614	88	46	1	:	tunables	0	0	0	:	slabdata	209	209	0
trace_event_file	9752	9752	88	46	1	:	tunables	0	0	0	:	slabdata	212	212	0
---
kmalloc-8k	342	354	8192	4	8	:	tunables	0	0	0	:	slabdata	90	90	0
kmalloc-8k	371	378	8192	4	8	:	tunables	0	0	0	:	slabdata	99	99	0
---
kmalloc-4k	2414	2448	4096	8	8	:	tunables	0	0	0	:	slabdata	306	306	0
kmalloc-4k	2500	2520	4096	8	8	:	tunables	0	0	0	:	slabdata	315	315	0
---

[root@nixos:~]#  ./1.rb 7 8
biovec-max	348	416	4096	8	8	:	tunables	0	0	0	:	slabdata	52	52	0
biovec-max	377	424	4096	8	8	:	tunables	0	0	0	:	slabdata	53	53	0
---
dmaengine-unmap-16	4728	5103	192	21	1	:	tunables	0	0	0	:	slabdata	243	243	0
dmaengine-unmap-16	4037	6300	192	21	1	:	tunables	0	0	0	:	slabdata	300	300	0
---
kernfs_node_cache	60911	61536	128	32	1	:	tunables	0	0	0	:	slabdata	1923	1923	0
kernfs_node_cache	60357	63936	128	32	1	:	tunables	0	0	0	:	slabdata	1998	1998	0
---
filp	19831	21664	256	32	2	:	tunables	0	0	0	:	slabdata	677	677	0
filp	19416	21696	256	32	2	:	tunables	0	0	0	:	slabdata	678	678	0
---
vm_area_struct	76586	78780	200	20	1	:	tunables	0	0	0	:	slabdata	3939	3939	0
vm_area_struct	71563	78980	200	20	1	:	tunables	0	0	0	:	slabdata	3949	3949	0
---
task_struct	1835	1880	3840	8	8	:	tunables	0	0	0	:	slabdata	235	235	0
task_struct	1854	1968	3840	8	8	:	tunables	0	0	0	:	slabdata	246	246	0
---
anon_vma_chain	33101	34112	64	64	1	:	tunables	0	0	0	:	slabdata	533	533	0
anon_vma_chain	32029	35648	64	64	1	:	tunables	0	0	0	:	slabdata	557	557	0
---
anon_vma	20409	21114	88	46	1	:	tunables	0	0	0	:	slabdata	459	459	0
anon_vma	20058	22264	88	46	1	:	tunables	0	0	0	:	slabdata	484	484	0
---
Acpi-Parse	2555	2555	56	73	1	:	tunables	0	0	0	:	slabdata	35	35	0
Acpi-Parse	2628	2628	56	73	1	:	tunables	0	0	0	:	slabdata	36	36	0
---
kmalloc-8k	335	348	8192	4	8	:	tunables	0	0	0	:	slabdata	90	90	0
kmalloc-8k	413	427	8192	4	8	:	tunables	0	0	0	:	slabdata	109	109	0
---
kmalloc-4k	2427	2456	4096	8	8	:	tunables	0	0	0	:	slabdata	307	307	0
kmalloc-4k	2530	2584	4096	8	8	:	tunables	0	0	0	:	slabdata	323	323	0
---
kmalloc-96	4988	5754	96	42	1	:	tunables	0	0	0	:	slabdata	137	137	0
kmalloc-96	6678	6678	96	42	1	:	tunables	0	0	0	:	slabdata	159	159	0
---
kmalloc-64	23484	24256	64	64	1	:	tunables	0	0	0	:	slabdata	379	379	0
kmalloc-64	23256	24576	64	64	1	:	tunables	0	0	0	:	slabdata	384	384	0
---

[root@nixos:~]# 
```
In all cases, proc_inode_cache was present. This problem is not unique to NixOS, and it does not seem to depend on hardware, although it is possible that the size of the memory affects its reproduction. [Here](https://forum.manjaro.org/t/ram-usage-grows-significantly-after-waking-up-pc-from-sleep/63870/1) is a link to the problem in Manjaro.

**Notify maintainers**
@thoughtpolice

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16, NixOS, 20.09.4064.1b688ca59ba (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.4064.1b688ca59ba"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
attribute:
- linuxPackages_latest
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124040
