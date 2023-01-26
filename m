From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Our Paint
Date: Thu, 26 Jan 2023 15:04:31 +0000
Message-ID: <208940.c1405145149@nixpkgs.nixlore.dev>
In-Reply-To: <208940@nixpkgs.nixlore.dev>
References: <208940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208940#issuecomment-1405145149
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It crashes for me too.

Stack trace of current head
<pre>
                Stack trace of thread 2317:
                #0  0x00000000004aaf60 la_LabelGetMinWidth (OurPaint + 0xaaf60)
                #1  0x00000000004567fa la_AddRowNode (OurPaint + 0x567fa)
                #2  0x000000000045c6d7 la_UpdateUiListRecursive (OurPaint + 0x5c6d7)
                #3  0x000000000045de9d laEnclosePanelContent (OurPaint + 0x5de9d)
                #4  0x000000000045e0ff laEnableSplashPanel (OurPaint + 0x5e0ff)
                #5  0x00000000004329d7 our_EnableSplashPanel (OurPaint + 0x329d7)
                #6  0x000000000042d090 main (OurPaint + 0x2d090)
                #7  0x00007fe6db65424e __libc_start_call_main (libc.so.6 + 0x2924e)
                #8  0x00007fe6db654309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
                #9  0x000000000042d1c5 _start (OurPaint + 0x2d1c5)

                Stack trace of thread 2319:
                #0  0x00007fe6db6b07d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007fe6db6b3202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                #2  0x00007fe6d98c2199 cnd_wait (crocus_dri.so + 0x105199)
                #3  0x00007fe6d987407b util_queue_thread_func (crocus_dri.so + 0xb707b)
                #4  0x00007fe6d98c20d7 impl_thrd_routine (crocus_dri.so + 0x1050d7)
                #5  0x00007fe6db6b3e86 start_thread (libc.so.6 + 0x88e86)
                #6  0x00007fe6db73ad30 __clone3 (libc.so.6 + 0x10fd30)

                Stack trace of thread 2322:
                #0  0x00007fe6db6b07d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007fe6db6b3202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                #2  0x00007fe6d98c2199 cnd_wait (crocus_dri.so + 0x105199)
                #3  0x00007fe6d987407b util_queue_thread_func (crocus_dri.so + 0xb707b)
                #4  0x00007fe6d98c20d7 impl_thrd_routine (crocus_dri.so + 0x1050d7)
                #5  0x00007fe6db6b3e86 start_thread (libc.so.6 + 0x88e86)
                #6  0x00007fe6db73ad30 __clone3 (libc.so.6 + 0x10fd30)

                Stack trace of thread 2318:
                #0  0x00007fe6db52c9fb longest_match (libz.so.1 + 0x49fb)
                #1  0x00007fe6db52e258 deflate_slow (libz.so.1 + 0x6258)
                #2  0x00007fe6db52f0c4 deflate (libz.so.1 + 0x70c4)
                #3  0x00007fe6d98788b6 util_compress_deflate (crocus_dri.so + 0xbb8b6)
                #4  0x00007fe6d986cc82 create_cache_item_header_and_blob (crocus_dri.so + 0xafc82)
                #5  0x00007fe6d986d5ba disk_cache_write_item_to_disk (crocus_dri.so + 0xb05ba)
                #6  0x00007fe6d986beb3 cache_put (crocus_dri.so + 0xaeeb3)
                #7  0x00007fe6d9874138 util_queue_thread_func (crocus_dri.so + 0xb7138)
                #8  0x00007fe6d98c20d7 impl_thrd_routine (crocus_dri.so + 0x1050d7)
                #9  0x00007fe6db6b3e86 start_thread (libc.so.6 + 0x88e86)
                #10 0x00007fe6db73ad30 __clone3 (libc.so.6 + 0x10fd30)
</pre>
