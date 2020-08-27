From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-5.9.0-rc2: NixOS stage1 boot does not recognize disk
Date: Thu, 27 Aug 2020 13:15:51 +0000
Message-ID: <96466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96466
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all: of course this is not supported and I cannot expect this to work. I'm just opening this issue to record my progress and make it findable in search engines :)

When I switch to linux versions 5.9.0-rc1 (vanilla) or 5.9.0-rc2 (vanilla from the drm-tip branch), NixOS does not get through the stage1, but produces the following error instead of asking for my disk password:

```
nvme nvme0: failed to set APST feature (-19)
```

-19 is the Linux error code `ENODEV`/'No such device'.

I tried setting kernel parameters `nvme_core.default_ps_max_latency_us=5500` (or 200 or 0), but that didn't have any effect.

Reading https://nixos.org/nixos/manual/#sec-boot-problems and adding `boot.shell_on_fail` to `kernelParams` gave me an opportunity to look at dmesg, which revealed the attached trace
![IMG_20200827_183231](https://user-images.githubusercontent.com/131856/91470595-2fec2e00-e895-11ea-910d-10bfbb39dd7f.png). Some highlights:

```
WARNING: CPU: 10 PID: 7 at mm/page_alloc.c:4864 __alloc_pages_nodemask
Workqueue: nvme-reset-wq nvme_reset_work [nvme]
RIP: 0010:__alloc_pages_nodemask
Call Trace:
  dma_direct_alloc_pages
  nvme_alloc_queue
  nvme_reset_work
  ? enqueue_task_fair
  ? check_preempt_curr
  ? nvm_irq_check
nvme nvme0: Removing after probe failure status: -12
nvme nvme0: failed to set APST feature (-19)
```

Linux error code -12 is 'Out of memory', which matches the fact that the trace ends in dma_direct_alloc_pages.

The warning at mm/page_alloc.c:4864 is:

```
        /*
	 * There are several places where we assume that the order value is sane
	 * so bail out early if the request is out of bound.
	 */
	if (unlikely(order >= MAX_ORDER)) {
		WARN_ON_ONCE(!(gfp_mask & __GFP_NOWARN));
		return NULL;
	}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96466
