From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] several gcc11 fixes
Date: Sat, 16 Apr 2022 16:15:04 +0000
Message-ID: <168877.c1100699557@nixpkgs.nixlore.dev>
In-Reply-To: <168877@nixpkgs.nixlore.dev>
References: <168877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168877#issuecomment-1100699557
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing, refactor deliandra packages to use gcc10 instead of gcc11, seems like there is a bug upstream that wasn't caught before and there hasn't been new releases in a while:
```
/nix/store/19xbyxc31snlk60cil7cx6l4xw126ids-gcc-11.2.0/include/c++/11.2.0/bits/stl_vector.h:1483:9: error: no match for 'operator==' (operand types are 'std::_Vector_base<logline, slice_allocator<logline> >::_Tp_alloc_type' {aka 'std::allocator_traits<slice_allocator<logline> >::rebind_alloc<logline>'} and 'std::_Vector_base<logline, slice_allocator<logline> >::_Tp_alloc_type' {aka 'std::allocator_traits<slice_allocator<logline> >::rebind_alloc<logline>'})
 1483 |         __glibcxx_assert(_Alloc_traits::propagate_on_container_swap::value
      |         ^~~~~~~~~~~~~~~~
```
