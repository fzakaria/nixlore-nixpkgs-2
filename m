From: "robelsharma" <robelsharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meld on Mac M1 is broken.
Date: Mon, 13 Nov 2023 13:09:21 +0000
Message-ID: <151803.c1808136138@nixpkgs.nixlore.dev>
In-Reply-To: <151803@nixpkgs.nixlore.dev>
References: <151803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151803#issuecomment-1808136138
X-GitHub-Login: robelsharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still seeing this issue on Macbook Pro M1. Any fix for this yet?

``
Process:               Meld [20072]
Path:                  /Applications/Meld.app/Contents/MacOS/Meld
Identifier:            org.gnome.meld
Version:               3.21.0.osx3 (3.21.0.osx3)
Code Type:             X86-64 (Translated)
Parent Process:        launchd [1]
User ID:               501

Date/Time:             2023-11-13 17:03:54.1468 +0400
OS Version:            macOS 14.0 (23A344)
Report Version:        12
Anonymous UUID:        5763A84F-3AEE-80C5-2B90-2889D5411493

Sleep/Wake UUID:       B9FA0E52-16DB-4746-8157-F9D2494E1CE3

Time Awake Since Boot: 92000 seconds
Time Since Wake:       1619 seconds

System Integrity Protection: enabled

Notes:
PC register does not match crashing frame (0x0 vs 0x7FF8A3A9EA78)

Crashed Thread:        0  Dispatch queue: com.apple.main-thread

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000

Termination Reason:    Namespace SIGNAL, Code 6 Abort trap: 6
Terminating Process:   Meld [20072]

Error Formulating Crash Report:
PC register does not match crashing frame (0x0 vs 0x7FF8A3A9EA78)

Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   ???                           	    0x7ff8a3a9ea78 ???
1   libsystem_kernel.dylib        	    0x7ff8136b47a6 __pthread_kill + 10
2   libsystem_pthread.dylib       	    0x7ff8136ecf30 pthread_kill + 262
3   libsystem_c.dylib             	    0x7ff81360ba4d abort + 126
4   libsystem_c.dylib             	    0x7ff81360ad60 __assert_rtn + 314
5   libcairo.2.dylib              	       0x10dd82aa3 _cairo_surface_release_source_image.cold.1 + 35
6   libcairo.2.dylib              	       0x10dd23d50 _cairo_surface_release_source_image + 32
7   libcairo.2.dylib              	       0x10dd4e899 DataProviderReleaseCallback + 25
8   CoreGraphics                  	    0x7ff81915e281 data_release_info + 31
9   CoreGraphics                  	    0x7ff8191171dd data_provider_finalize + 54
10  CoreGraphics                  	    0x7ff8190df038 data_provider_retain_count + 74
11  CoreFoundation                	    0x7ff813891823 _CFRelease + 495
12  CoreGraphics                  	    0x7ff81913d7b5 image_finalize + 103
13  CoreFoundation                	    0x7ff81389174d _CFRelease + 281
14  CoreGraphics                  	    0x7ff819185129 CG::DisplayListResourceImage::~DisplayListResourceImage() + 23
15  CoreGraphics                  	    0x7ff819185102 CG::DisplayListResourceImage::~DisplayListResourceImage() + 14
16  CoreGraphics                  	    0x7ff81970f477 std::__1::shared_ptr<CG::DisplayListResourceImage>::~shared_ptr[abi:v160006]() + 49
17  CoreGraphics                  	    0x7ff819707a23 std::__1::__tree<std::__1::shared_ptr<CG::DisplayListResourceImage>, CG::CompareResourceImage, std::__1::allocator<std::__1::shared_ptr<CG::DisplayListResourceImage>>>::destroy(std::__1::__tree_node<std::__1::shared_ptr<CG::DisplayListResourceImage>, void*>*) + 47
18  CoreGraphics                  	    0x7ff819707a0e std::__1::__tree<std::__1::shared_ptr<CG::DisplayListResourceImage>, CG::CompareResourceImage, std::__1::allocator<std::__1::shared_ptr<CG::DisplayListResourceImage>>>::destroy(std::__1::__tree_node<std::__1::shared_ptr<CG::DisplayListResourceImage>, void*>*) + 26
19  CoreGraphics                  	    0x7ff819707a1a std::__1::__tree<std::__1::shared_ptr<CG::DisplayListResourceImage>, CG::CompareResourceImage, std::__1::allocator<std::__1::shared_ptr<CG::DisplayListResourceImage>>>::destroy(std::__1::__tree_node<std::__1::shared_ptr<CG::DisplayListResourceImage>, void*>*) + 38
20  CoreGraphics                  	    0x7ff819707a1a std::__1::__tree<std::__1::shared_ptr<CG::DisplayListResourceImage>, CG::CompareResourceImage, std::__1::allocator<std::__1::shared_ptr<CG::DisplayListResourceImage>>>::destroy(std::__1::__tree_node<std::__1::shared_ptr<CG::DisplayListResourceImage>, void*>*) + 38
21  CoreGraphics                  	    0x7ff819184fe3 CG::DisplayList::~DisplayList() + 301
22  CoreFoundation                	    0x7ff81389174d _CFRelease + 281
23  libobjc.A.dylib               	    0x7ff81332bd5d object_cxxDestructFromClass(objc_object*, objc_class*) + 83
24  libobjc.A.dylib               	    0x7ff81332519c objc_destructInstance + 96
25  libobjc.A.dylib               	    0x7ff81332512b _objc_rootDealloc + 62
26  AppKit                        	    0x7ff8176617ce -[NSViewBackingStoreImage dealloc] + 41
27  QuartzCore                    	    0x7ff81c119281 CA::release_objects(X::List<void const*>*) + 21
28  QuartzCore                    	    0x7ff81c10a354 CA::Transaction::commit() + 1548
29  AppKit                        	    0x7ff816e8bc6d __62+[CATransaction(NSCATransaction) NS_setFlushesWithDisplayLink]_block_invoke + 285
30  AppKit                        	    0x7ff817959339 ___NSRunLoopObserverCreateWithHandler_block_invoke + 41
31  CoreFoundation                	    0x7ff8137c7f1c __CFRUNLOOP_IS_CALLING_OUT_TO_AN_OBSERVER_CALLBACK_FUNCTION__ + 23
32  CoreFoundation                	    0x7ff8137c7e41 __CFRunLoopDoObservers + 493
33  CoreFoundation                	    0x7ff8137c73c3 __CFRunLoopRun + 850
34  CoreFoundation                	    0x7ff8137c6a69 CFRunLoopRunSpecific + 557
35  HIToolbox                     	    0x7ff81e4f89d9 RunCurrentEventLoopInMode + 292
36  HIToolbox                     	    0x7ff81e4f8616 ReceiveNextEventCommon + 201
37  HIToolbox                     	    0x7ff81e4f8531 _BlockUntilNextEventMatchingListInModeWithFilter + 66
38  AppKit                        	    0x7ff816d300c5 _DPSNextEvent + 880
39  AppKit                        	    0x7ff817621150 -[NSApplication(NSEventRouting) _nextEventMatchingEventMask:untilDate:inMode:dequeue:] + 1304
40  libgdk-3.0.dylib              	       0x10f3f4c4c poll_func + 172
41  libglib-2.0.0.dylib           	       0x10d66f48d g_main_context_iterate + 445
42  libglib-2.0.0.dylib           	       0x10d66f594 g_main_context_iteration + 100
43  libgio-2.0.0.dylib            	       0x10e34123d g_application_run + 541
44  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
45  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
46  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
47  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
48  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
49  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
50  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
51  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
52  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
53  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
54  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
55  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
56  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
57  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
58  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
59  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
60  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
61  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
62  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
63  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
64  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
65  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
66  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
67  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
68  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
69  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
70  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
71  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
72  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
73  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
74  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
75  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
76  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
77  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
78  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
79  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
80  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
81  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
82  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
83  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
84  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
85  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
86  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
87  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
88  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
89  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
90  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
91  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
92  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
93  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
94  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
95  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
96  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
97  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
98  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
99  libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
100 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
101 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
102 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
103 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
104 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
105 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
106 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
107 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
108 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
109 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
110 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
111 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
112 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
113 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
114 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
115 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
116 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
117 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
118 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
119 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
120 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
121 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
122 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
123 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
124 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
125 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
126 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
127 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
128 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
129 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
130 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
131 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
132 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
133 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
134 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
135 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
136 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
137 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
138 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
139 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
140 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
141 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
142 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
143 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
144 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
145 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
146 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
147 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
148 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
149 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
150 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
151 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
152 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
153 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
154 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
155 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
156 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
157 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
158 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
159 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
160 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
161 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
162 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
163 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
164 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
165 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
166 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
167 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
168 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
169 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
170 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
171 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
172 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
173 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
174 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
175 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
176 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
177 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
178 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
179 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
180 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
181 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
182 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
183 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
184 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
185 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
186 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
187 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
188 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
189 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
190 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
191 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
192 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
193 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
194 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
195 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
196 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
197 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
198 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
199 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
200 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
201 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
202 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
203 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
204 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
205 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
206 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
207 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
208 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
209 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
210 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
211 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
212 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
213 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
214 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
215 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
216 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
217 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
218 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
219 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
220 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
221 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
222 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
223 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
224 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
225 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
226 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
227 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
228 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
229 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
230 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
231 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
232 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
233 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
234 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
235 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
236 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
237 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
238 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
239 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
240 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
241 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
242 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
243 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
244 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
245 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
246 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
247 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
248 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
249 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
250 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
251 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
252 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
253 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
254 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
255 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
256 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
257 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
258 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
259 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
260 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
261 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
262 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
263 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
264 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
265 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
266 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
267 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
268 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
269 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
270 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
271 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
272 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
273 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
274 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
275 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
276 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
277 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
278 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
279 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
280 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
281 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
282 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
283 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
284 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
285 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
286 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
287 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
288 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
289 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
290 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
291 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
292 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
293 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
294 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
295 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
296 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
297 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
298 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
299 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
300 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
301 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
302 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
303 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
304 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
305 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
306 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
307 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
308 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
309 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
310 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
311 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
312 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
313 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
314 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
315 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
316 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
317 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
318 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
319 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
320 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
321 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
322 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
323 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
324 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
325 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
326 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
327 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
328 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
329 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
330 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
331 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
332 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
333 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
334 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
335 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
336 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
337 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
338 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
339 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
340 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
341 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
342 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
343 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
344 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
345 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
346 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
347 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
348 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
349 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
350 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
351 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
352 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
353 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
354 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
355 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
356 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
357 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
358 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
359 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
360 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
361 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
362 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
363 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
364 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
365 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
366 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
367 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
368 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
369 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
370 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
371 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
372 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
373 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
374 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
375 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
376 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
377 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
378 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
379 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
380 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
381 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
382 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
383 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
384 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
385 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
386 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
387 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
388 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
389 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
390 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
391 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
392 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
393 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
394 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
395 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
396 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
397 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
398 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
399 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
400 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
401 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
402 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
403 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
404 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
405 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
406 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
407 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
408 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
409 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
410 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
411 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
412 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
413 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
414 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
415 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
416 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
417 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
418 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
419 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
420 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
421 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
422 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
423 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
424 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
425 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
426 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
427 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
428 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
429 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
430 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
431 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
432 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
433 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
434 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
435 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
436 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
437 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
438 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
439 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
440 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
441 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
442 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
443 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
444 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
445 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
446 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
447 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
448 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
449 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
450 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
451 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
452 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
453 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
454 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
455 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
456 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
457 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
458 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
459 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
460 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
461 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
462 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
463 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
464 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
465 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
466 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
467 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
468 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
469 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
470 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
471 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
472 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
473 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
474 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
475 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
476 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
477 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
478 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
479 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
480 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
481 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
482 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
483 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
484 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
485 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
486 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
487 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
488 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
489 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
490 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
491 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
492 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
493 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
494 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
495 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
496 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
497 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
498 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
499 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
500 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
501 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
502 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
503 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
504 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
505 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
506 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
507 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
508 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
509 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76
510 libffi.6.dylib                	       0x10b4168ac ffi_call_unix64 + 76

Thread 1:: com.apple.rosetta.exceptionserver
0   runtime                       	    0x7ff7ffc102b4 0x7ff7ffc0c000 + 17076

Thread 2:
0   runtime                       	    0x7ff7ffc2e94c 0x7ff7ffc0c000 + 141644

Thread 3:
0   runtime                       	    0x7ff7ffc2e94c 0x7ff7ffc0c000 + 141644

Thread 4:
0   runtime                       	    0x7ff7ffc2e94c 0x7ff7ffc0c000 + 141644

Thread 5:: gmain
0   ???                           	    0x7ff8a3a9ea78 ???
1   libsystem_kernel.dylib        	    0x7ff8136b484e poll + 10
2   libglib-2.0.0.dylib           	       0x10d66f48d g_main_context_iterate + 445
3   libglib-2.0.0.dylib           	       0x10d6713f8 glib_worker_main + 120
4   libglib-2.0.0.dylib           	       0x10d69cc32 g_thread_proxy + 66
5   libsystem_pthread.dylib       	    0x7ff8136ed202 _pthread_start + 99
6   libsystem_pthread.dylib       	    0x7ff8136e8bab thread_start + 15

Thread 6:: pool-org.gnome.
0   ???                           	    0x7ff8a3a9ea78 ???
1   libsystem_kernel.dylib        	    0x7ff8136b05d6 __psynch_cvwait + 10
2   libsystem_pthread.dylib       	    0x7ff8136ed79c _pthread_cond_wait + 1260
3   libglib-2.0.0.dylib           	       0x10d6c6681 g_cond_wait_until + 129
4   libglib-2.0.0.dylib           	       0x10d6392de g_async_queue_pop_intern_unlocked + 142
5   libglib-2.0.0.dylib           	       0x10d69db9a g_thread_pool_thread_proxy + 154
6   libglib-2.0.0.dylib           	       0x10d69cc32 g_thread_proxy + 66
7   libsystem_pthread.dylib       	    0x7ff8136ed202 _pthread_start + 99
8   libsystem_pthread.dylib       	    0x7ff8136e8bab thread_start + 15

Thread 7:: pool-org.gnome.
0   ???                           	    0x7ff8a3a9ea78 ???
1   libsystem_kernel.dylib        	    0x7ff8136b05d6 __psynch_cvwait + 10
2   libsystem_pthread.dylib       	    0x7ff8136ed79c _pthread_cond_wait + 1260
3   libglib-2.0.0.dylib           	       0x10d6c6681 g_cond_wait_until + 129
4   libglib-2.0.0.dylib           	       0x10d6392de g_async_queue_pop_intern_unlocked + 142
5   libglib-2.0.0.dylib           	       0x10d69db9a g_thread_pool_thread_proxy + 154
6   libglib-2.0.0.dylib           	       0x10d69cc32 g_thread_proxy + 66
7   libsystem_pthread.dylib       	    0x7ff8136ed202 _pthread_start + 99
8   libsystem_pthread.dylib       	    0x7ff8136e8bab thread_start + 15

Thread 8:
0   runtime                       	    0x7ff7ffc2e94c 0x7ff7ffc0c000 + 141644

Thread 9:
0   runtime                       	    0x7ff7ffc2e94c 0x7ff7ffc0c000 + 141644

Thread 10:
0   runtime                       	    0x7ff7ffc2e94c 0x7ff7ffc0c000 + 141644

Thread 11:
0   runtime                       	    0x7ff7ffc2e94c 0x7ff7ffc0c000 + 141644

Thread 12:
0   runtime                       	    0x7ff7ffc2e94c 0x7ff7ffc0c000 + 141644

Thread 13:: com.apple.NSEventThread
0   ???                           	    0x7ff8a3a9ea78 ???
1   libsystem_kernel.dylib        	    0x7ff8136ada2e mach_msg2_trap + 10
2   libsystem_kernel.dylib        	    0x7ff8136bbe4a mach_msg2_internal + 84
3   libsystem_kernel.dylib        	    0x7ff8136b4b6e mach_msg_overwrite + 653
4   libsystem_kernel.dylib        	    0x7ff8136add1f mach_msg + 19
5   CoreFoundation                	    0x7ff8137c8b59 __CFRunLoopServiceMachPort + 143
6   CoreFoundation                	    0x7ff8137c75cc __CFRunLoopRun + 1371
7   CoreFoundation                	    0x7ff8137c6a69 CFRunLoopRunSpecific + 557
8   AppKit                        	    0x7ff816e8d3e0 _NSEventThread + 122
9   libsystem_pthread.dylib       	    0x7ff8136ed202 _pthread_start + 99
10  libsystem_pthread.dylib       	    0x7ff8136e8bab thread_start + 15

Thread 0 crashed with X86 Thread State (64-bit):
  rax: 0x0000000000000000  rbx: 0x0000000000000000  rcx: 0x0000000000000000  rdx: 0x0000000000000000
  rdi: 0x0000000110d2c000  rsi: 0x0000000200480240  rbp: 0x000000000000082c  rsp: 0x0000000000000000
   r8: 0x00000003044d65e8   r9: 0x000000000000082c  r10: 0x0000000000000000  r11: 0x0000000000000000
  r12: 0x0000000000000103  r13: 0x000000010dd944d7  r14: 0x0000000200480240  r15: 0x0000000000000016
  rip: <unavailable>       rfl: 0x0000000000000287
 tmp0: 0xffffffffffffffff tmp1: 0x00007ff8a3a9ea4c tmp2: 0x00007ff8136b479c

Binary Images:
       0x2003d4000 -        0x200473fff dyld (*) <1289b60a-4980-342d-b1a4-250bbee392f1> /usr/lib/dyld
       0x1136e4000 -        0x1136e8fff libpixbufloader-svg.so (*) <c3e35e40-b3c4-3833-a8fc-9de358d8bc2c> /Applications/Meld.app/Contents/Resources/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader-svg.so
       0x11372b000 -        0x11375afff librsvg-2.2.dylib (*) <87ed231d-1f3c-31a7-90de-f502bf978db1> /Applications/Meld.app/Contents/Frameworks/librsvg-2.2.dylib
       0x1137b8000 -        0x1137e4fff libcroco-0.6.3.dylib (*) <7d17f4e5-ebc7-3c53-95b5-8ce468ad1f3b> /Applications/Meld.app/Contents/Frameworks/libcroco-0.6.3.dylib
       0x112f06000 -        0x112f15fff libobjc-trampolines.dylib (*) <71d6744a-feb5-33e6-be9b-3a2258cf6f23> /usr/lib/libobjc-trampolines.dylib
       0x10f65f000 -        0x10f66cfff libgtkmacintegration-gtk3.2.dylib (*) <67eb44bd-0557-3a37-9829-5f64bc98af23> /Applications/Meld.app/Contents/Frameworks/libgtkmacintegration-gtk3.2.dylib
       0x10f4fe000 -        0x10f500fff mmap.so (*) <267a6ed4-4437-3110-b355-230fdfd70199> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/mmap.so
       0x112ab4000 -        0x112af4fff _decimal.so (*) <6e6db4ab-09ee-3fa9-ad58-1e6adf746d51> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_decimal.so
       0x1108e3000 -        0x1108f8fff _AppKit.so (*) <f3cc44d5-4e56-32cb-b963-8d98e1f90bdc> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/AppKit/_AppKit.so
       0x10d625000 -        0x10d625fff _inlines.so (*) <61331da7-6604-3c56-bef0-f090e23f995b> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/AppKit/_inlines.so
       0x1109b7000 -        0x110a2dfff libgtksourceview-4.0.dylib (*) <cd025015-2b56-3268-9b01-9a8ea54d6285> /Applications/Meld.app/Contents/Frameworks/libgtksourceview-4.0.dylib
       0x111b1b000 -        0x111c60fff libxml2.2.dylib (*) <bb4f85e4-fe0b-3240-8332-5b68bcdeb423> /Applications/Meld.app/Contents/Frameworks/libxml2.2.dylib
       0x110d90000 -        0x11128afff libgtk-3.0.dylib (*) <b54d9caa-55fb-32ba-8c75-30044d202cd7> /Applications/Meld.app/Contents/Frameworks/libgtk-3.0.dylib
       0x10f531000 -        0x10f54bfff libatk-1.0.0.dylib (*) <be1c4225-c179-3db9-ab6e-1df6024fea40> /Applications/Meld.app/Contents/Frameworks/libatk-1.0.0.dylib
       0x10f3c2000 -        0x10f41bfff libgdk-3.0.dylib (*) <231908c0-f8c4-3978-b3f0-b373cc6e95c1> /Applications/Meld.app/Contents/Frameworks/libgdk-3.0.dylib
       0x10ee8f000 -        0x10ee9efff libpangocairo-1.0.0.dylib (*) <31e4654b-0c12-3301-ab3a-c701eaed059d> /Applications/Meld.app/Contents/Frameworks/libpangocairo-1.0.0.dylib
       0x10f690000 -        0x10f6fdfff libepoxy.0.dylib (*) <78c388cf-b1f1-3620-beed-0828e1654b26> /Applications/Meld.app/Contents/Frameworks/libepoxy.0.dylib
       0x10eece000 -        0x10eedafff libpangoft2-1.0.0.dylib (*) <add3de5f-f439-3eb8-a581-713530bab7cb> /Applications/Meld.app/Contents/Frameworks/libpangoft2-1.0.0.dylib
       0x10f153000 -        0x10f18efff libgdk_pixbuf-2.0.0.dylib (*) <ed3c1423-8f61-35a7-84a1-6179c2ef9db3> /Applications/Meld.app/Contents/Frameworks/libgdk_pixbuf-2.0.0.dylib
       0x10f1fe000 -        0x10f242fff libjpeg.9.dylib (*) <ed6f8b69-d8ef-3c6a-9525-6959cea0e5ed> /Applications/Meld.app/Contents/Frameworks/libjpeg.9.dylib
       0x10f2b3000 -        0x10f328fff libtiff.5.dylib (*) <ae73e0ec-d43c-3579-85bd-a4912b57590d> /Applications/Meld.app/Contents/Frameworks/libtiff.5.dylib
       0x10ede2000 -        0x10ee1cfff libpango-1.0.0.dylib (*) <d691e537-66d2-3cf2-9734-897db1201ea7> /Applications/Meld.app/Contents/Frameworks/libpango-1.0.0.dylib
       0x10e229000 -        0x10e245fff libfribidi.0.dylib (*) <f75f866b-f0ed-3d0e-8f13-b67207477b66> /Applications/Meld.app/Contents/Frameworks/libfribidi.0.dylib
       0x10ef62000 -        0x10f028fff libharfbuzz.0.dylib (*) <074602b0-cc3e-35e7-bb55-5d071876849a> /Applications/Meld.app/Contents/Frameworks/libharfbuzz.0.dylib
       0x10d5b5000 -        0x10d5cbfff _cairo.so (*) <8f676adb-a7c4-379a-b585-991fc943b29b> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/cairo/_cairo.so
       0x10d158000 -        0x10d15afff _gi_cairo.cpython-36m-darwin.so (*) <25116a9f-ca42-3440-adf8-4064658832ac> /Applications/Meld.app/Contents/Resources/lib/python3.6/gi/_gi_cairo.cpython-36m-darwin.so
       0x10dcb9000 -        0x10dd9efff libcairo.2.dylib (*) <d687c0e6-56d7-33f6-83e4-c8b505660469> /Applications/Meld.app/Contents/Frameworks/libcairo.2.dylib
       0x10d172000 -        0x10d177fff libcairo-gobject.2.dylib (*) <a3d40da4-0e1a-315d-9b31-ec41c4890aac> /Applications/Meld.app/Contents/Frameworks/libcairo-gobject.2.dylib
       0x10df6f000 -        0x10e016fff libpixman-1.0.dylib (*) <9356adf6-b3eb-36f2-906f-9b809d0a9c41> /Applications/Meld.app/Contents/Frameworks/libpixman-1.0.dylib
       0x10d301000 -        0x10d33efff libfontconfig.1.dylib (*) <b553127c-0c7d-3cdc-87ca-1943dbaab6fb> /Applications/Meld.app/Contents/Frameworks/libfontconfig.1.dylib
       0x10ec4a000 -        0x10eceffff libfreetype.6.dylib (*) <4a43f9e1-b136-31da-ad8c-01866faed20c> /Applications/Meld.app/Contents/Frameworks/libfreetype.6.dylib
       0x10d529000 -        0x10d55afff libpng16.16.dylib (*) <60b70c56-b9f1-3e8d-a98f-3b9a793613d6> /Applications/Meld.app/Contents/Frameworks/libpng16.16.dylib
       0x10d18b000 -        0x10d1bcfff _gi.cpython-36m-darwin.so (*) <04777852-2c2b-3117-9c31-b53a4d5a2f96> /Applications/Meld.app/Contents/Resources/lib/python3.6/gi/_gi.cpython-36m-darwin.so
       0x10d632000 -        0x10d758fff libglib-2.0.0.dylib (*) <7937929d-4ab5-34b6-9cdf-5795edc9c119> /Applications/Meld.app/Contents/Frameworks/libglib-2.0.0.dylib
       0x10d23f000 -        0x10d265fff libgirepository-1.0.1.dylib (*) <404f7923-150b-3a6f-85a6-aad6952100e8> /Applications/Meld.app/Contents/Frameworks/libgirepository-1.0.1.dylib
       0x10d3bc000 -        0x10d3f5fff libgobject-2.0.0.dylib (*) <236dc226-f534-3c26-9672-e1933bc8cc78> /Applications/Meld.app/Contents/Frameworks/libgobject-2.0.0.dylib
       0x10d145000 -        0x10d146fff libgmodule-2.0.0.dylib (*) <eb7b3ed4-c9b9-385b-9c07-8e3a64b355d0> /Applications/Meld.app/Contents/Frameworks/libgmodule-2.0.0.dylib
       0x10e2a6000 -        0x10e3e0fff libgio-2.0.0.dylib (*) <dbc4484e-488a-3399-8996-5bdfa16b1982> /Applications/Meld.app/Contents/Frameworks/libgio-2.0.0.dylib
       0x10c5ff000 -        0x10c600fff _inlines.so (*) <d7566573-9a3d-3971-abb5-efa6c3ffec85> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/Foundation/_inlines.so
       0x10c669000 -        0x10c66ffff _Foundation.so (*) <33e52fdb-b579-3187-84a7-057938da0b85> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/Foundation/_Foundation.so
       0x10c64a000 -        0x10c651fff _CoreFoundation.so (*) <4a7841d9-dbfc-355e-89fc-ed0ad87e57c2> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/CoreFoundation/_CoreFoundation.so
       0x10c5b3000 -        0x10c5b3fff _inlines.so (*) <a2653c09-64df-3e18-a872-a085991d0a53> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/CoreFoundation/_inlines.so
       0x10c3b0000 -        0x10c3b0fff _opcode.so (*) <142d57fc-8cd1-3786-a02c-f6a22c4c852b> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_opcode.so
       0x10c232000 -        0x10c233fff _random.so (*) <c25c048f-9d24-3e0b-b755-9280ffc81375> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_random.so
       0x10c03c000 -        0x10c03cfff _bisect.so (*) <5a9007d8-2257-3b81-9300-14f4e2407f3a> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_bisect.so
       0x10c614000 -        0x10c624fff _sha3.so (*) <413065e9-1c65-305c-b108-75a675407840> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_sha3.so
       0x10c599000 -        0x10c59ffff _blake2.so (*) <1e66fcf5-4a57-3661-b9ad-56c202e29b57> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_blake2.so
       0x10c39d000 -        0x10c3a0fff _hashlib.so (*) <5909f5c3-926d-3d8b-9819-3a725d904fbe> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_hashlib.so
       0x10c683000 -        0x10c6e1fff libssl.1.1.dylib (*) <27ec1846-f55c-3393-a939-33093ffb3c55> /Applications/Meld.app/Contents/Frameworks/libssl.1.1.dylib
       0x10c9f5000 -        0x10cbc1fff libcrypto.1.1.dylib (*) <157d441d-3ef1-3f4e-a42c-1e6bf9dcb21d> /Applications/Meld.app/Contents/Frameworks/libcrypto.1.1.dylib
       0x10c521000 -        0x10c530fff _datetime.so (*) <208fa740-e671-36e3-9ef8-6e58e80f31bb> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_datetime.so
       0x10c02a000 -        0x10c02dfff binascii.so (*) <e875de5b-3d07-32dc-b205-10620ac79f7f> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/binascii.so
       0x10c42f000 -        0x10c43bfff pyexpat.so (*) <d143ff29-3b49-3659-a400-e588afef2605> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/pyexpat.so
       0x10c204000 -        0x10c20dfff _elementtree.so (*) <cc1fa529-a294-3ae4-bebd-1f312b9c2061> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_elementtree.so
       0x10c3c4000 -        0x10c3e6fff libexpat.1.6.7.dylib (*) <d7e11c1b-6d12-32d6-b585-b35c7a803326> /Applications/Meld.app/Contents/Frameworks/libexpat.1.6.7.dylib
       0x10c23f000 -        0x10c292fff _objc.so (*) <5554f2ca-a5dc-3db7-9c89-9fae9234549b> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/objc/_objc.so
       0x10c0e9000 -        0x10c0effff array.so (*) <cddf0bdb-ef2f-3def-a2f9-e52a300ef056> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/array.so
       0x10c159000 -        0x10c162fff _socket.so (*) <beacc7f6-f845-362b-98ac-19c0b400ee78> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_socket.so
       0x10c108000 -        0x10c11ffff _pickle.so (*) <9ac5d3c8-c69b-37ce-87d2-02b3dc99c5f7> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_pickle.so
       0x10c087000 -        0x10c08efff math.so (*) <ba904184-acd9-331e-b4dc-8fa29e162001> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/math.so
       0x10c015000 -        0x10c018fff select.so (*) <02499913-0839-3931-a5dd-cb575cbcfe71> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/select.so
       0x10c007000 -        0x10c008fff _posixsubprocess.so (*) <4b776ccb-0885-3669-9608-564ad99becad> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_posixsubprocess.so
       0x10b4e5000 -        0x10b4eafff _struct.so (*) <dfa46aba-d235-3a1e-bba1-7b0b3ae3affe> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_struct.so
       0x10b49f000 -        0x10b4b1fff _ctypes.so (*) <a2fb5166-fb69-3dbc-9e5c-ff135c74a896> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_ctypes.so
       0x10b411000 -        0x10b416fff libffi.6.dylib (*) <1acd0e1a-f7e4-3b46-b511-8df8354b8e6b> /Applications/Meld.app/Contents/Frameworks/libffi.6.dylib
       0x10b404000 -        0x10b405fff grp.so (*) <8f3106cf-50fc-3140-8f16-cc7c3eada7be> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/grp.so
       0x10b3ec000 -        0x10b3f0fff _lzma.so (*) <b8c8061b-1c18-308d-9079-66df1f4d16b9> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_lzma.so
       0x10b42a000 -        0x10b44cfff liblzma.5.dylib (*) <b53cd836-9fef-37bf-a843-5d997a76dccf> /Applications/Meld.app/Contents/Frameworks/liblzma.5.dylib
       0x10ac7d000 -        0x10ac7ffff _bz2.so (*) <e0b86a48-dcbb-3838-96fd-8b2226d8fa28> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_bz2.so
       0x10aba9000 -        0x10abaafff _heapq.so (*) <137e82a9-a835-3ad1-a113-03f4c60156e3> /Applications/Meld.app/Contents/Resources/lib/python3.6/lib-dynload/_heapq.so
       0x10ab94000 -        0x10ab98fff zlib.cpython-36m-darwin.so (*) <7df13c5e-7bcd-3b3c-b8be-8900cbb7eb3c> /Applications/Meld.app/Contents/Resources/zlib.cpython-36m-darwin.so
       0x10abc2000 -        0x10abd7fff libz.1.2.11.dylib (*) <389c57cd-9c40-325d-87f5-25bbcc14f39d> /Applications/Meld.app/Contents/Frameworks/libz.1.2.11.dylib
       0x10ac94000 -        0x10aea0fff libpython3.6m.dylib (*) <5266ff2c-5537-3e97-8b27-31e98163e2c0> /Applications/Meld.app/Contents/Frameworks/libpython3.6m.dylib
       0x10aa12000 -        0x10aa1bfff libintl.8.dylib (*) <b5080e24-a045-3356-ae20-8b2636496560> /Applications/Meld.app/Contents/Frameworks/libintl.8.dylib
    0x7ff7ffc0c000 -     0x7ff7ffc3bfff runtime (*) <31538c50-034b-3469-ae9f-0fffbd6f4de1> /usr/libexec/rosetta/runtime
       0x108024000 -        0x108077fff libRosettaRuntime (*) <29e3f175-b88d-3239-bd82-326cde98f820> /Library/Apple/*/libRosettaRuntime
       0x100000000 -        0x100005fff org.gnome.meld (3.21.0.osx3) <e37428d1-cc34-329b-b7bf-62cfeab0fae3> /Applications/Meld.app/Contents/MacOS/Meld
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???
    0x7ff8136ac000 -     0x7ff8136e6ff7 libsystem_kernel.dylib (*) <3690c1fc-599f-39ff-bbdb-85422e9a996c> /usr/lib/system/libsystem_kernel.dylib
    0x7ff8136e7000 -     0x7ff8136f2fff libsystem_pthread.dylib (*) <33c43114-85f0-3f32-86d7-8e6a2403d38c> /usr/lib/system/libsystem_pthread.dylib
    0x7ff81358c000 -     0x7ff813613fff libsystem_c.dylib (*) <3e9a5bfa-50c0-3a96-9291-4826c62d1182> /usr/lib/system/libsystem_c.dylib
    0x7ff8190d3000 -     0x7ff819964fe4 com.apple.CoreGraphics (2.0) <50335b4a-4c62-36dc-a380-6e5cfb5a8427> /System/Library/Frameworks/CoreGraphics.framework/Versions/A/CoreGraphics
    0x7ff81374c000 -     0x7ff813be4ffc com.apple.CoreFoundation (6.9) <c71c408a-6a88-3cd0-aebf-9012bc196571> /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation
    0x7ff81331c000 -     0x7ff81335dff8 libobjc.A.dylib (*) <60634ae0-7323-3ad8-81e8-faf7ba2f33b1> /usr/lib/libobjc.A.dylib
    0x7ff816cf1000 -     0x7ff8180f2fff com.apple.AppKit (6.9) <70a55260-7bb1-3c07-aac3-402d42fa9913> /System/Library/Frameworks/AppKit.framework/Versions/C/AppKit
    0x7ff81c108000 -     0x7ff81c4abff3 com.apple.QuartzCore (1.11) <b67c66ab-c1f1-3094-b36f-a64a99b0d585> /System/Library/Frameworks/QuartzCore.framework/Versions/A/QuartzCore
    0x7ff81e4c8000 -     0x7ff81e763ff4 com.apple.HIToolbox (2.1.1) <ad043d3b-2199-381b-96f2-2d827bae0c57> /System/Library/Frameworks/Carbon.framework/Versions/A/Frameworks/HIToolbox.framework/Versions/A/HIToolbox

External Modification Summary:
  Calls made by other processes targeting this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by all processes on this machine:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0

VM Region Summary:
ReadOnly portion of Libraries: Total=473.0M resident=0K(0%) swapped_out_or_unallocated=473.0M(100%)
Writable regions: Total=959.4M written=0K(0%) resident=0K(0%) swapped_out=0K(0%) unallocated=959.4M(100%)

                                VIRTUAL   REGION
REGION TYPE                        SIZE    COUNT (non-coalesced)
===========                     =======  =======
Accelerate framework               128K        1
Activity Tracing                   256K        1
CG image                            36K        3
CG raster data                     376K        2
ColorSync                          236K       30
CoreAnimation                     35.6M       57
CoreGraphics                        16K        3
CoreUI image data                  912K        6
Foundation                          16K        1
Kernel Alloc Once                    8K        1
MALLOC                           735.0M       56
MALLOC guard page                  192K       12
Rosetta Arena                     4096K        2
Rosetta Generic                   1392K      345
Rosetta IndirectBranch            1024K        1
Rosetta JIT                      128.0M        1
Rosetta Return Stack               260K       26
Rosetta Thread Context             260K       26
STACK GUARD                         32K        8
Stack                             14.2M       13
Stack Guard                       56.0M        5
VM_ALLOCATE                       21.9M      150
VM_ALLOCATE (reserved)              56K       10         reserved VM address space (unallocated)
__CTF                               824        1
__DATA                            20.4M      443
__DATA_CONST                      18.2M      217
__DATA_DIRTY                       810K      111
__FONT_DATA                        2352        1
__LINKEDIT                       142.1M       81
__LLVM                            10.4M        5
__OBJC_RO                         70.5M        1
__OBJC_RW                         2151K        2
__TEXT                           330.9M      456
dyld private memory               4360K        4
mapped file                        7.3G      803
shared memory                      820K       19
unshared pmap                     13.0M        8
===========                     =======  =======
TOTAL                              8.8G     2912
TOTAL, minus reserved VM space     8.8G     2912

-----------
Full Report
-----------

{"app_name":"Meld","timestamp":"2023-11-13 17:03:54.00 +0400","app_version":"3.21.0.osx3","slice_uuid":"e37428d1-cc34-329b-b7bf-62cfeab0fae3","build_version":"3.21.0.osx3","platform":1,"bundleID":"org.gnome.meld","share_with_app_devs":1,"is_first_party":0,"bug_type":"309","os_version":"macOS 14.0 (23A344)","roots_installed":0,"name":"Meld","incident_id":"2492AE99-DF3C-4127-AC4E-1D76AC2B6651"}
{
  "uptime" : 92000,
  "procRole" : "Foreground",
  "version" : 2,
  "userID" : 501,
  "deployVersion" : 210,
  "modelCode" : "MacBookPro17,1",
  "coalitionID" : 12031,
  "osVersion" : {
    "train" : "macOS 14.0",
    "build" : "23A344",
    "releaseType" : "User"
  },
  "captureTime" : "2023-11-13 17:03:54.1468 +0400",
  "codeSigningMonitor" : 1,
  "incident" : "2492AE99-DF3C-4127-AC4E-1D76AC2B6651",
  "pid" : 20072,
  "translated" : true,
  "cpuType" : "X86-64",
  "roots_installed" : 0,
  "bug_type" : "309",
  "procLaunch" : "2023-11-13 17:03:44.5428 +0400",
  "procStartAbsTime" : 2212088281714,
  "procExitAbsTime" : 2212318269658,
  "procName" : "Meld",
  "procPath" : "\/Applications\/Meld.app\/Contents\/MacOS\/Meld",
  "bundleInfo" : {"CFBundleShortVersionString":"3.21.0.osx3","CFBundleVersion":"3.21.0.osx3","CFBundleIdentifier":"org.gnome.meld"},
  "storeInfo" : {"deviceIdentifierForVendor":"A93CE019-D6AF-504A-860A-B6EA6E95E822","thirdParty":true},
  "parentProc" : "launchd",
  "parentPid" : 1,
  "coalitionName" : "org.gnome.meld",
  "crashReporterKey" : "5763A84F-3AEE-80C5-2B90-2889D5411493",
  "codeSigningID" : "",
  "codeSigningTeamID" : "",
  "codeSigningValidationCategory" : 0,
  "codeSigningTrustLevel" : 4294967295,
  "wakeTime" : 1619,
  "sleepWakeUUID" : "B9FA0E52-16DB-4746-8157-F9D2494E1CE3",
  "sip" : "enabled",
  "exception" : {"codes":"0x0000000000000000, 0x0000000000000000","rawCodes":[0,0],"type":"EXC_CRASH","signal":"SIGABRT"},
  "termination" : {"flags":0,"code":6,"namespace":"SIGNAL","indicator":"Abort trap: 6","byProc":"Meld","byPid":20072},
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "faultingThread" : 0,
  "threads" : [{"triggered":true,"id":860115,"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":2092},"r12":{"value":259},"rosetta":{"tmp2":{"value":140703454414748},"tmp1":{"value":140705874438732},"tmp0":{"value":18446744073709551615}},"rbx":{"value":0},"r8":{"value":12957083112},"r15":{"value":22},"r10":{"value":0},"rdx":{"value":0},"rdi":{"value":4577214464},"r9":{"value":2092},"r13":{"value":4527310039},"rflags":{"value":647},"rax":{"value":0},"rsp":{"value":0},"r11":{"value":0},"rcx":{"value":0},"r14":{"value":8594653760,"symbolLocation":0,"symbol":"_main_thread"},"rsi":{"value":8594653760,"symbolLocation":0,"symbol":"_main_thread"}},"queue":"com.apple.main-thread","frames":[{"imageOffset":140705874438776,"imageIndex":77},{"imageOffset":34726,"symbol":"__pthread_kill","symbolLocation":10,"imageIndex":78},{"imageOffset":24368,"symbol":"pthread_kill","symbolLocation":262,"imageIndex":79},{"imageOffset":522829,"symbol":"abort","symbolLocation":126,"imageIndex":80},{"imageOffset":519520,"symbol":"__assert_rtn","symbolLocation":314,"imageIndex":80},{"imageOffset":826019,"symbol":"_cairo_surface_release_source_image.cold.1","symbolLocation":35,"imageIndex":26},{"imageOffset":437584,"symbol":"_cairo_surface_release_source_image","symbolLocation":32,"imageIndex":26},{"imageOffset":612505,"symbol":"DataProviderReleaseCallback","symbolLocation":25,"imageIndex":26},{"imageOffset":569985,"symbol":"data_release_info","symbolLocation":31,"imageIndex":81},{"imageOffset":279005,"symbol":"data_provider_finalize","symbolLocation":54,"imageIndex":81},{"imageOffset":49208,"symbol":"data_provider_retain_count","symbolLocation":74,"imageIndex":81},{"imageOffset":1333283,"symbol":"_CFRelease","symbolLocation":495,"imageIndex":82},{"imageOffset":436149,"symbol":"image_finalize","symbolLocation":103,"imageIndex":81},{"imageOffset":1333069,"symbol":"_CFRelease","symbolLocation":281,"imageIndex":82},{"imageOffset":729385,"symbol":"CG::DisplayListResourceImage::~DisplayListResourceImage()","symbolLocation":23,"imageIndex":81},{"imageOffset":729346,"symbol":"CG::DisplayListResourceImage::~DisplayListResourceImage()","symbolLocation":14,"imageIndex":81},{"imageOffset":6538359,"symbol":"std::__1::shared_ptr<CG::DisplayListResourceImage>::~shared_ptr[abi:v160006]()","symbolLocation":49,"imageIndex":81},{"imageOffset":6507043,"symbol":"std::__1::__tree<std::__1::shared_ptr<CG::DisplayListResourceImage>, CG::CompareResourceImage, std::__1::allocator<std::__1::shared_ptr<CG::DisplayListResourceImage>>>::destroy(std::__1::__tree_node<std::__1::shared_ptr<CG::DisplayListResourceImage>, void*>*)","symbolLocation":47,"imageIndex":81},{"imageOffset":6507022,"symbol":"std::__1::__tree<std::__1::shared_ptr<CG::DisplayListResourceImage>, CG::CompareResourceImage, std::__1::allocator<std::__1::shared_ptr<CG::DisplayListResourceImage>>>::destroy(std::__1::__tree_node<std::__1::shared_ptr<CG::DisplayListResourceImage>, void*>*)","symbolLocation":26,"imageIndex":81},{"imageOffset":6507034,"symbol":"std::__1::__tree<std::__1::shared_ptr<CG::DisplayListResourceImage>, CG::CompareResourceImage, std::__1::allocator<std::__1::shared_ptr<CG::DisplayListResourceImage>>>::destroy(std::__1::__tree_node<std::__1::shared_ptr<CG::DisplayListResourceImage>, void*>*)","symbolLocation":38,"imageIndex":81},{"imageOffset":6507034,"symbol":"std::__1::__tree<std::__1::shared_ptr<CG::DisplayListResourceImage>, CG::CompareResourceImage, std::__1::allocator<std::__1::shared_ptr<CG::DisplayListResourceImage>>>::destroy(std::__1::__tree_node<std::__1::shared_ptr<CG::DisplayListResourceImage>, void*>*)","symbolLocation":38,"imageIndex":81},{"imageOffset":729059,"symbol":"CG::DisplayList::~DisplayList()","symbolLocation":301,"imageIndex":81},{"imageOffset":1333069,"symbol":"_CFRelease","symbolLocation":281,"imageIndex":82},{"imageOffset":64861,"symbol":"object_cxxDestructFromClass(objc_object*, objc_class*)","symbolLocation":83,"imageIndex":83},{"imageOffset":37276,"symbol":"objc_destructInstance","symbolLocation":96,"imageIndex":83},{"imageOffset":37163,"symbol":"_objc_rootDealloc","symbolLocation":62,"imageIndex":83},{"imageOffset":9897934,"symbol":"-[NSViewBackingStoreImage dealloc]","symbolLocation":41,"imageIndex":84},{"imageOffset":70273,"symbol":"CA::release_objects(X::List<void const*>*)","symbolLocation":21,"imageIndex":85},{"imageOffset":9044,"symbol":"CA::Transaction::commit()","symbolLocation":1548,"imageIndex":85},{"imageOffset":1682541,"symbol":"__62+[CATransaction(NSCATransaction) NS_setFlushesWithDisplayLink]_block_invoke","symbolLocation":285,"imageIndex":84},{"imageOffset":13009721,"symbol":"___NSRunLoopObserverCreateWithHandler_block_invoke","symbolLocation":41,"imageIndex":84},{"imageOffset":507676,"symbol":"__CFRUNLOOP_IS_CALLING_OUT_TO_AN_OBSERVER_CALLBACK_FUNCTION__","symbolLocation":23,"imageIndex":82},{"imageOffset":507457,"symbol":"__CFRunLoopDoObservers","symbolLocation":493,"imageIndex":82},{"imageOffset":504771,"symbol":"__CFRunLoopRun","symbolLocation":850,"imageIndex":82},{"imageOffset":502377,"symbol":"CFRunLoopRunSpecific","symbolLocation":557,"imageIndex":82},{"imageOffset":199129,"symbol":"RunCurrentEventLoopInMode","symbolLocation":292,"imageIndex":86},{"imageOffset":198166,"symbol":"ReceiveNextEventCommon","symbolLocation":201,"imageIndex":86},{"imageOffset":197937,"symbol":"_BlockUntilNextEventMatchingListInModeWithFilter","symbolLocation":66,"imageIndex":86},{"imageOffset":258245,"symbol":"_DPSNextEvent","symbolLocation":880,"imageIndex":84},{"imageOffset":9634128,"symbol":"-[NSApplication(NSEventRouting) _nextEventMatchingEventMask:untilDate:inMode:dequeue:]","symbolLocation":1304,"imageIndex":84},{"imageOffset":207948,"symbol":"poll_func","symbolLocation":172,"imageIndex":14},{"imageOffset":251021,"symbol":"g_main_context_iterate","symbolLocation":445,"imageIndex":33},{"imageOffset":251284,"symbol":"g_main_context_iteration","symbolLocation":100,"imageIndex":33},{"imageOffset":635453,"symbol":"g_application_run","symbolLocation":541,"imageIndex":37},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64},{"imageOffset":22700,"symbol":"ffi_call_unix64","symbolLocation":76,"imageIndex":64}]},{"id":860177,"name":"com.apple.rosetta.exceptionserver","threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":9908489551872},"r12":{"value":140705879676608},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":4462471084555},"tmp0":{"value":10337986281472}},"rbx":{"value":4462471084555},"r8":{"value":2307},"r15":{"value":4831842304},"r10":{"value":10767483011072},"rdx":{"value":0},"rdi":{"value":0},"r9":{"value":64011},"r13":{"value":4429749120},"rflags":{"value":2097734},"rax":{"value":268451845},"rsp":{"value":10337986281472},"r11":{"value":811135892751122433},"rcx":{"value":17314086914},"r14":{"value":4483824588},"rsi":{"value":2616}},"frames":[{"imageOffset":17076,"imageIndex":74}]},{"id":860179,"frames":[{"imageOffset":141644,"imageIndex":74}],"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744073709551615},"r12":{"value":0},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":0},"tmp0":{"value":0}},"rbx":{"value":0},"r8":{"value":0},"r15":{"value":0},"r10":{"value":0},"rdx":{"value":12957667328},"rdi":{"value":0},"r9":{"value":0},"r13":{"value":0},"rflags":{"value":531},"rax":{"value":12958203904},"rsp":{"value":409602},"r11":{"value":0},"rcx":{"value":8707},"r14":{"value":0},"rsi":{"value":0}}},{"id":860206,"frames":[{"imageOffset":141644,"imageIndex":74}],"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744073709551615},"r12":{"value":0},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":0},"tmp0":{"value":0}},"rbx":{"value":0},"r8":{"value":0},"r15":{"value":0},"r10":{"value":0},"rdx":{"value":12958224384},"rdi":{"value":0},"r9":{"value":0},"r13":{"value":0},"rflags":{"value":531},"rax":{"value":12958760960},"rsp":{"value":409604},"r11":{"value":0},"rcx":{"value":15111},"r14":{"value":0},"rsi":{"value":0}}},{"id":860221,"frames":[{"imageOffset":141644,"imageIndex":74}],"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744073709551615},"r12":{"value":0},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":0},"tmp0":{"value":0}},"rbx":{"value":0},"r8":{"value":0},"r15":{"value":0},"r10":{"value":0},"rdx":{"value":12958781440},"rdi":{"value":0},"r9":{"value":0},"r13":{"value":0},"rflags":{"value":531},"rax":{"value":12959318016},"rsp":{"value":409604},"r11":{"value":0},"rcx":{"value":24579},"r14":{"value":0},"rsi":{"value":0}}},{"id":860462,"name":"gmain","threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744069414584320},"r12":{"value":4519886432,"symbolLocation":0,"symbol":"g_poll"},"rosetta":{"tmp2":{"value":140703454414916},"tmp1":{"value":140705874438732},"tmp0":{"value":18446744073709551615}},"rbx":{"value":105553163193056},"r8":{"value":105553131564560},"r15":{"value":2},"r10":{"value":105553163193056},"rdx":{"value":4559},"rdi":{"value":9223372032559808513},"r9":{"value":18446744069414584320},"r13":{"value":105553178878512},"rflags":{"value":658},"rax":{"value":4},"rsp":{"value":860462},"r11":{"value":2043},"rcx":{"value":0},"r14":{"value":4559},"rsi":{"value":4520781032,"symbolLocation":0,"symbol":"g__main_loop_lock"}},"frames":[{"imageOffset":140705874438776,"imageIndex":77},{"imageOffset":34894,"symbol":"poll","symbolLocation":10,"imageIndex":78},{"imageOffset":251021,"symbol":"g_main_context_iterate","symbolLocation":445,"imageIndex":33},{"imageOffset":259064,"symbol":"glib_worker_main","symbolLocation":120,"imageIndex":33},{"imageOffset":437298,"symbol":"g_thread_proxy","symbolLocation":66,"imageIndex":33},{"imageOffset":25090,"symbol":"_pthread_start","symbolLocation":99,"imageIndex":79},{"imageOffset":7083,"symbol":"thread_start","symbolLocation":15,"imageIndex":79}]},{"id":860472,"name":"pool-org.gnome.","threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":160},"r12":{"value":499893000},"rosetta":{"tmp2":{"value":140703454397900},"tmp1":{"value":140705874438732},"tmp0":{"value":18446744073709551615}},"rbx":{"value":0},"r8":{"value":105553147502080},"r15":{"value":24064},"r10":{"value":0},"rdx":{"value":24064},"rdi":{"value":499893000},"r9":{"value":160},"r13":{"value":103358388002560},"rflags":{"value":658},"rax":{"value":260},"rsp":{"value":0},"r11":{"value":2816},"rcx":{"value":0},"r14":{"value":24320},"rsi":{"value":0}},"frames":[{"imageOffset":140705874438776,"imageIndex":77},{"imageOffset":17878,"symbol":"__psynch_cvwait","symbolLocation":10,"imageIndex":78},{"imageOffset":26524,"symbol":"_pthread_cond_wait","symbolLocation":1260,"imageIndex":79},{"imageOffset":607873,"symbol":"g_cond_wait_until","symbolLocation":129,"imageIndex":33},{"imageOffset":29406,"symbol":"g_async_queue_pop_intern_unlocked","symbolLocation":142,"imageIndex":33},{"imageOffset":441242,"symbol":"g_thread_pool_thread_proxy","symbolLocation":154,"imageIndex":33},{"imageOffset":437298,"symbol":"g_thread_proxy","symbolLocation":66,"imageIndex":33},{"imageOffset":25090,"symbol":"_pthread_start","symbolLocation":99,"imageIndex":79},{"imageOffset":7083,"symbol":"thread_start","symbolLocation":15,"imageIndex":79}]},{"id":860473,"name":"pool-org.gnome.","threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":160},"r12":{"value":500000000},"rosetta":{"tmp2":{"value":140703454397900},"tmp1":{"value":140705874438732},"tmp0":{"value":18446744073709551615}},"rbx":{"value":0},"r8":{"value":105553147502272},"r15":{"value":24064},"r10":{"value":0},"rdx":{"value":24064},"rdi":{"value":500000000},"r9":{"value":160},"r13":{"value":103354093035520},"rflags":{"value":658},"rax":{"value":4},"rsp":{"value":0},"r11":{"value":2816},"rcx":{"value":0},"r14":{"value":24576},"rsi":{"value":0}},"frames":[{"imageOffset":140705874438776,"imageIndex":77},{"imageOffset":17878,"symbol":"__psynch_cvwait","symbolLocation":10,"imageIndex":78},{"imageOffset":26524,"symbol":"_pthread_cond_wait","symbolLocation":1260,"imageIndex":79},{"imageOffset":607873,"symbol":"g_cond_wait_until","symbolLocation":129,"imageIndex":33},{"imageOffset":29406,"symbol":"g_async_queue_pop_intern_unlocked","symbolLocation":142,"imageIndex":33},{"imageOffset":441242,"symbol":"g_thread_pool_thread_proxy","symbolLocation":154,"imageIndex":33},{"imageOffset":437298,"symbol":"g_thread_proxy","symbolLocation":66,"imageIndex":33},{"imageOffset":25090,"symbol":"_pthread_start","symbolLocation":99,"imageIndex":79},{"imageOffset":7083,"symbol":"thread_start","symbolLocation":15,"imageIndex":79}]},{"id":860483,"frames":[{"imageOffset":141644,"imageIndex":74}],"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744073709551615},"r12":{"value":0},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":0},"tmp0":{"value":0}},"rbx":{"value":0},"r8":{"value":0},"r15":{"value":0},"r10":{"value":0},"rdx":{"value":12960403456},"rdi":{"value":0},"r9":{"value":0},"r13":{"value":0},"rflags":{"value":531},"rax":{"value":12960940032},"rsp":{"value":409602},"r11":{"value":0},"rcx":{"value":62979},"r14":{"value":0},"rsi":{"value":0}}},{"id":860484,"frames":[{"imageOffset":141644,"imageIndex":74}],"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744073709551615},"r12":{"value":0},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":0},"tmp0":{"value":0}},"rbx":{"value":0},"r8":{"value":0},"r15":{"value":0},"r10":{"value":0},"rdx":{"value":12960960512},"rdi":{"value":0},"r9":{"value":0},"r13":{"value":0},"rflags":{"value":531},"rax":{"value":12961497088},"rsp":{"value":409602},"r11":{"value":0},"rcx":{"value":45067},"r14":{"value":0},"rsi":{"value":0}}},{"id":860485,"frames":[{"imageOffset":141644,"imageIndex":74}],"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744073709551615},"r12":{"value":0},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":0},"tmp0":{"value":0}},"rbx":{"value":0},"r8":{"value":0},"r15":{"value":0},"r10":{"value":0},"rdx":{"value":12961517568},"rdi":{"value":0},"r9":{"value":0},"r13":{"value":0},"rflags":{"value":531},"rax":{"value":12962054144},"rsp":{"value":409604},"r11":{"value":0},"rcx":{"value":63235},"r14":{"value":0},"rsi":{"value":0}}},{"id":860486,"frames":[{"imageOffset":141644,"imageIndex":74}],"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744073709551615},"r12":{"value":0},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":0},"tmp0":{"value":0}},"rbx":{"value":0},"r8":{"value":0},"r15":{"value":0},"r10":{"value":0},"rdx":{"value":12962074624},"rdi":{"value":0},"r9":{"value":0},"r13":{"value":0},"rflags":{"value":531},"rax":{"value":12962611200},"rsp":{"value":409604},"r11":{"value":0},"rcx":{"value":45315},"r14":{"value":0},"rsi":{"value":0}}},{"id":860487,"frames":[{"imageOffset":141644,"imageIndex":74}],"threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":18446744073709551615},"r12":{"value":0},"rosetta":{"tmp2":{"value":0},"tmp1":{"value":0},"tmp0":{"value":0}},"rbx":{"value":0},"r8":{"value":0},"r15":{"value":0},"r10":{"value":0},"rdx":{"value":12962631680},"rdi":{"value":0},"r9":{"value":0},"r13":{"value":0},"rflags":{"value":531},"rax":{"value":12963168256},"rsp":{"value":409604},"r11":{"value":0},"rcx":{"value":62723},"r14":{"value":0},"rsi":{"value":0}}},{"id":860499,"name":"com.apple.NSEventThread","threadState":{"flavor":"x86_THREAD_STATE","rbp":{"value":259514808926208},"r12":{"value":4294967295},"rosetta":{"tmp2":{"value":140703454445130},"tmp1":{"value":140705874439016},"tmp0":{"value":18446744073709551615}},"rbx":{"value":259514808926208},"r8":{"value":0},"r15":{"value":259514808926208},"r10":{"value":259514808926208},"rdx":{"value":8589934592},"rdi":{"value":4294967295},"r9":{"value":259514808926208},"r13":{"value":21592279046},"rflags":{"value":643},"rax":{"value":268451845},"rsp":{"value":0},"r11":{"value":0},"rcx":{"value":21592279046},"r14":{"value":2},"rsi":{"value":2}},"frames":[{"imageOffset":140705874438776,"imageIndex":77},{"imageOffset":6702,"symbol":"mach_msg2_trap","symbolLocation":10,"imageIndex":78},{"imageOffset":65098,"symbol":"mach_msg2_internal","symbolLocation":84,"imageIndex":78},{"imageOffset":35694,"symbol":"mach_msg_overwrite","symbolLocation":653,"imageIndex":78},{"imageOffset":7455,"symbol":"mach_msg","symbolLocation":19,"imageIndex":78},{"imageOffset":510809,"symbol":"__CFRunLoopServiceMachPort","symbolLocation":143,"imageIndex":82},{"imageOffset":505292,"symbol":"__CFRunLoopRun","symbolLocation":1371,"imageIndex":82},{"imageOffset":502377,"symbol":"CFRunLoopRunSpecific","symbolLocation":557,"imageIndex":82},{"imageOffset":1688544,"symbol":"_NSEventThread","symbolLocation":122,"imageIndex":84},{"imageOffset":25090,"symbol":"_pthread_start","symbolLocation":99,"imageIndex":79},{"imageOffset":7083,"symbol":"thread_start","symbolLocation":15,"imageIndex":79}]}],
  "usedImages" : [
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 8593948672,
    "size" : 655360,
    "uuid" : "1289b60a-4980-342d-b1a4-250bbee392f1",
    "path" : "\/usr\/lib\/dyld",
    "name" : "dyld"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4620959744,
    "size" : 20480,
    "uuid" : "c3e35e40-b3c4-3833-a8fc-9de358d8bc2c",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/gdk-pixbuf-2.0\/2.10.0\/loaders\/libpixbufloader-svg.so",
    "name" : "libpixbufloader-svg.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4621250560,
    "size" : 196608,
    "uuid" : "87ed231d-1f3c-31a7-90de-f502bf978db1",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/librsvg-2.2.dylib",
    "name" : "librsvg-2.2.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4621828096,
    "size" : 184320,
    "uuid" : "7d17f4e5-ebc7-3c53-95b5-8ce468ad1f3b",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libcroco-0.6.3.dylib",
    "name" : "libcroco-0.6.3.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4612710400,
    "size" : 65536,
    "uuid" : "71d6744a-feb5-33e6-be9b-3a2258cf6f23",
    "path" : "\/usr\/lib\/libobjc-trampolines.dylib",
    "name" : "libobjc-trampolines.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4553306112,
    "size" : 57344,
    "uuid" : "67eb44bd-0557-3a37-9829-5f64bc98af23",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgtkmacintegration-gtk3.2.dylib",
    "name" : "libgtkmacintegration-gtk3.2.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4551860224,
    "size" : 12288,
    "uuid" : "267a6ed4-4437-3110-b355-230fdfd70199",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/mmap.so",
    "name" : "mmap.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4608180224,
    "size" : 266240,
    "uuid" : "6e6db4ab-09ee-3fa9-ad58-1e6adf746d51",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_decimal.so",
    "name" : "_decimal.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4572721152,
    "size" : 90112,
    "uuid" : "f3cc44d5-4e56-32cb-b963-8d98e1f90bdc",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/AppKit\/_AppKit.so",
    "name" : "_AppKit.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4519514112,
    "size" : 4096,
    "uuid" : "61331da7-6604-3c56-bef0-f090e23f995b",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/AppKit\/_inlines.so",
    "name" : "_inlines.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4573589504,
    "size" : 487424,
    "uuid" : "cd025015-2b56-3268-9b01-9a8ea54d6285",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgtksourceview-4.0.dylib",
    "name" : "libgtksourceview-4.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4591824896,
    "size" : 1335296,
    "uuid" : "bb4f85e4-fe0b-3240-8332-5b68bcdeb423",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libxml2.2.dylib",
    "name" : "libxml2.2.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4577624064,
    "size" : 5222400,
    "uuid" : "b54d9caa-55fb-32ba-8c75-30044d202cd7",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgtk-3.0.dylib",
    "name" : "libgtk-3.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4552069120,
    "size" : 110592,
    "uuid" : "be1c4225-c179-3db9-ab6e-1df6024fea40",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libatk-1.0.0.dylib",
    "name" : "libatk-1.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4550565888,
    "size" : 368640,
    "uuid" : "231908c0-f8c4-3978-b3f0-b373cc6e95c1",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgdk-3.0.dylib",
    "name" : "libgdk-3.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4545114112,
    "size" : 65536,
    "uuid" : "31e4654b-0c12-3301-ab3a-c701eaed059d",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libpangocairo-1.0.0.dylib",
    "name" : "libpangocairo-1.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4553506816,
    "size" : 450560,
    "uuid" : "78c388cf-b1f1-3620-beed-0828e1654b26",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libepoxy.0.dylib",
    "name" : "libepoxy.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4545372160,
    "size" : 53248,
    "uuid" : "add3de5f-f439-3eb8-a581-713530bab7cb",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libpangoft2-1.0.0.dylib",
    "name" : "libpangoft2-1.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4548014080,
    "size" : 245760,
    "uuid" : "ed3c1423-8f61-35a7-84a1-6179c2ef9db3",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgdk_pixbuf-2.0.0.dylib",
    "name" : "libgdk_pixbuf-2.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4548714496,
    "size" : 282624,
    "uuid" : "ed6f8b69-d8ef-3c6a-9525-6959cea0e5ed",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libjpeg.9.dylib",
    "name" : "libjpeg.9.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4549455872,
    "size" : 483328,
    "uuid" : "ae73e0ec-d43c-3579-85bd-a4912b57590d",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libtiff.5.dylib",
    "name" : "libtiff.5.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4544405504,
    "size" : 241664,
    "uuid" : "d691e537-66d2-3cf2-9734-897db1201ea7",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libpango-1.0.0.dylib",
    "name" : "libpango-1.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4532113408,
    "size" : 118784,
    "uuid" : "f75f866b-f0ed-3d0e-8f13-b67207477b66",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libfribidi.0.dylib",
    "name" : "libfribidi.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4545978368,
    "size" : 815104,
    "uuid" : "074602b0-cc3e-35e7-bb55-5d071876849a",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libharfbuzz.0.dylib",
    "name" : "libharfbuzz.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4519055360,
    "size" : 94208,
    "uuid" : "8f676adb-a7c4-379a-b585-991fc943b29b",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/cairo\/_cairo.so",
    "name" : "_cairo.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4514480128,
    "size" : 12288,
    "uuid" : "25116a9f-ca42-3440-adf8-4064658832ac",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/gi\/_gi_cairo.cpython-36m-darwin.so",
    "name" : "_gi_cairo.cpython-36m-darwin.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4526411776,
    "size" : 942080,
    "uuid" : "d687c0e6-56d7-33f6-83e4-c8b505660469",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libcairo.2.dylib",
    "name" : "libcairo.2.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4514586624,
    "size" : 24576,
    "uuid" : "a3d40da4-0e1a-315d-9b31-ec41c4890aac",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libcairo-gobject.2.dylib",
    "name" : "libcairo-gobject.2.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4529254400,
    "size" : 688128,
    "uuid" : "9356adf6-b3eb-36f2-906f-9b809d0a9c41",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libpixman-1.0.dylib",
    "name" : "libpixman-1.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4516220928,
    "size" : 253952,
    "uuid" : "b553127c-0c7d-3cdc-87ca-1943dbaab6fb",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libfontconfig.1.dylib",
    "name" : "libfontconfig.1.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4542734336,
    "size" : 679936,
    "uuid" : "4a43f9e1-b136-31da-ad8c-01866faed20c",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libfreetype.6.dylib",
    "name" : "libfreetype.6.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4518481920,
    "size" : 204800,
    "uuid" : "60b70c56-b9f1-3e8d-a98f-3b9a793613d6",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libpng16.16.dylib",
    "name" : "libpng16.16.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4514689024,
    "size" : 204800,
    "uuid" : "04777852-2c2b-3117-9c31-b53a4d5a2f96",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/gi\/_gi.cpython-36m-darwin.so",
    "name" : "_gi.cpython-36m-darwin.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4519567360,
    "size" : 1208320,
    "uuid" : "7937929d-4ab5-34b6-9cdf-5795edc9c119",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libglib-2.0.0.dylib",
    "name" : "libglib-2.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4515426304,
    "size" : 159744,
    "uuid" : "404f7923-150b-3a6f-85a6-aad6952100e8",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgirepository-1.0.1.dylib",
    "name" : "libgirepository-1.0.1.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4516986880,
    "size" : 237568,
    "uuid" : "236dc226-f534-3c26-9672-e1933bc8cc78",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgobject-2.0.0.dylib",
    "name" : "libgobject-2.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4514402304,
    "size" : 8192,
    "uuid" : "eb7b3ed4-c9b9-385b-9c07-8e3a64b355d0",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgmodule-2.0.0.dylib",
    "name" : "libgmodule-2.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4532625408,
    "size" : 1290240,
    "uuid" : "dbc4484e-488a-3399-8996-5bdfa16b1982",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libgio-2.0.0.dylib",
    "name" : "libgio-2.0.0.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4502581248,
    "size" : 8192,
    "uuid" : "d7566573-9a3d-3971-abb5-efa6c3ffec85",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/Foundation\/_inlines.so",
    "name" : "_inlines.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4503015424,
    "size" : 28672,
    "uuid" : "33e52fdb-b579-3187-84a7-057938da0b85",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/Foundation\/_Foundation.so",
    "name" : "_Foundation.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4502888448,
    "size" : 32768,
    "uuid" : "4a7841d9-dbfc-355e-89fc-ed0ad87e57c2",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/CoreFoundation\/_CoreFoundation.so",
    "name" : "_CoreFoundation.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4502269952,
    "size" : 4096,
    "uuid" : "a2653c09-64df-3e18-a872-a085991d0a53",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/CoreFoundation\/_inlines.so",
    "name" : "_inlines.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4500160512,
    "size" : 4096,
    "uuid" : "142d57fc-8cd1-3786-a02c-f6a22c4c852b",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_opcode.so",
    "name" : "_opcode.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4498595840,
    "size" : 8192,
    "uuid" : "c25c048f-9d24-3e0b-b755-9280ffc81375",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_random.so",
    "name" : "_random.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4496539648,
    "size" : 4096,
    "uuid" : "5a9007d8-2257-3b81-9300-14f4e2407f3a",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_bisect.so",
    "name" : "_bisect.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4502667264,
    "size" : 69632,
    "uuid" : "413065e9-1c65-305c-b108-75a675407840",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_sha3.so",
    "name" : "_sha3.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4502163456,
    "size" : 28672,
    "uuid" : "1e66fcf5-4a57-3661-b9ad-56c202e29b57",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_blake2.so",
    "name" : "_blake2.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4500082688,
    "size" : 16384,
    "uuid" : "5909f5c3-926d-3d8b-9819-3a725d904fbe",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_hashlib.so",
    "name" : "_hashlib.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4503121920,
    "size" : 389120,
    "uuid" : "27ec1846-f55c-3393-a939-33093ffb3c55",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libssl.1.1.dylib",
    "name" : "libssl.1.1.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4506734592,
    "size" : 1888256,
    "uuid" : "157d441d-3ef1-3f4e-a42c-1e6bf9dcb21d",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libcrypto.1.1.dylib",
    "name" : "libcrypto.1.1.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4501671936,
    "size" : 65536,
    "uuid" : "208fa740-e671-36e3-9ef8-6e58e80f31bb",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_datetime.so",
    "name" : "_datetime.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4496465920,
    "size" : 16384,
    "uuid" : "e875de5b-3d07-32dc-b205-10620ac79f7f",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/binascii.so",
    "name" : "binascii.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4500680704,
    "size" : 53248,
    "uuid" : "d143ff29-3b49-3659-a400-e588afef2605",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/pyexpat.so",
    "name" : "pyexpat.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4498407424,
    "size" : 40960,
    "uuid" : "cc1fa529-a294-3ae4-bebd-1f312b9c2061",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_elementtree.so",
    "name" : "_elementtree.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4500242432,
    "size" : 143360,
    "uuid" : "d7e11c1b-6d12-32d6-b585-b35c7a803326",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libexpat.1.6.7.dylib",
    "name" : "libexpat.1.6.7.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4498649088,
    "size" : 344064,
    "uuid" : "5554f2ca-a5dc-3db7-9c89-9fae9234549b",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/objc\/_objc.so",
    "name" : "_objc.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4497248256,
    "size" : 28672,
    "uuid" : "cddf0bdb-ef2f-3def-a2f9-e52a300ef056",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/array.so",
    "name" : "array.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4497707008,
    "size" : 40960,
    "uuid" : "beacc7f6-f845-362b-98ac-19c0b400ee78",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_socket.so",
    "name" : "_socket.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4497375232,
    "size" : 98304,
    "uuid" : "9ac5d3c8-c69b-37ce-87d2-02b3dc99c5f7",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_pickle.so",
    "name" : "_pickle.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4496846848,
    "size" : 32768,
    "uuid" : "ba904184-acd9-331e-b4dc-8fa29e162001",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/math.so",
    "name" : "math.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4496379904,
    "size" : 16384,
    "uuid" : "02499913-0839-3931-a5dd-cb575cbcfe71",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/select.so",
    "name" : "select.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4496322560,
    "size" : 8192,
    "uuid" : "4b776ccb-0885-3669-9608-564ad99becad",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_posixsubprocess.so",
    "name" : "_posixsubprocess.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4484648960,
    "size" : 24576,
    "uuid" : "dfa46aba-d235-3a1e-bba1-7b0b3ae3affe",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_struct.so",
    "name" : "_struct.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4484362240,
    "size" : 77824,
    "uuid" : "a2fb5166-fb69-3dbc-9e5c-ff135c74a896",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_ctypes.so",
    "name" : "_ctypes.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4483780608,
    "size" : 24576,
    "uuid" : "1acd0e1a-f7e4-3b46-b511-8df8354b8e6b",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libffi.6.dylib",
    "name" : "libffi.6.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4483727360,
    "size" : 8192,
    "uuid" : "8f3106cf-50fc-3140-8f16-cc7c3eada7be",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/grp.so",
    "name" : "grp.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4483629056,
    "size" : 20480,
    "uuid" : "b8c8061b-1c18-308d-9079-66df1f4d16b9",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_lzma.so",
    "name" : "_lzma.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4483883008,
    "size" : 143360,
    "uuid" : "b53cd836-9fef-37bf-a843-5d997a76dccf",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/liblzma.5.dylib",
    "name" : "liblzma.5.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4475834368,
    "size" : 12288,
    "uuid" : "e0b86a48-dcbb-3838-96fd-8b2226d8fa28",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_bz2.so",
    "name" : "_bz2.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4474966016,
    "size" : 8192,
    "uuid" : "137e82a9-a835-3ad1-a113-03f4c60156e3",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/lib\/python3.6\/lib-dynload\/_heapq.so",
    "name" : "_heapq.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4474880000,
    "size" : 20480,
    "uuid" : "7df13c5e-7bcd-3b3c-b8be-8900cbb7eb3c",
    "path" : "\/Applications\/Meld.app\/Contents\/Resources\/zlib.cpython-36m-darwin.so",
    "name" : "zlib.cpython-36m-darwin.so"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4475068416,
    "size" : 90112,
    "uuid" : "389c57cd-9c40-325d-87f5-25bbcc14f39d",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libz.1.2.11.dylib",
    "name" : "libz.1.2.11.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4475928576,
    "size" : 2150400,
    "uuid" : "5266ff2c-5537-3e97-8b27-31e98163e2c0",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libpython3.6m.dylib",
    "name" : "libpython3.6m.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4473298944,
    "size" : 40960,
    "uuid" : "b5080e24-a045-3356-ae20-8b2636496560",
    "path" : "\/Applications\/Meld.app\/Contents\/Frameworks\/libintl.8.dylib",
    "name" : "libintl.8.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 140703124471808,
    "size" : 196608,
    "uuid" : "31538c50-034b-3469-ae9f-0fffbd6f4de1",
    "path" : "\/usr\/libexec\/rosetta\/runtime",
    "name" : "runtime"
  },
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4429332480,
    "size" : 344064,
    "uuid" : "29e3f175-b88d-3239-bd82-326cde98f820",
    "path" : "\/Library\/Apple\/*\/libRosettaRuntime",
    "name" : "libRosettaRuntime"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 4294967296,
    "CFBundleShortVersionString" : "3.21.0.osx3",
    "CFBundleIdentifier" : "org.gnome.meld",
    "size" : 24576,
    "uuid" : "e37428d1-cc34-329b-b7bf-62cfeab0fae3",
    "path" : "\/Applications\/Meld.app\/Contents\/MacOS\/Meld",
    "name" : "Meld",
    "CFBundleVersion" : "3.21.0.osx3"
  },
  {
    "size" : 0,
    "source" : "A",
    "base" : 0,
    "uuid" : "00000000-0000-0000-0000-000000000000"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703454380032,
    "size" : 241656,
    "uuid" : "3690c1fc-599f-39ff-bbdb-85422e9a996c",
    "path" : "\/usr\/lib\/system\/libsystem_kernel.dylib",
    "name" : "libsystem_kernel.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703454621696,
    "size" : 49152,
    "uuid" : "33c43114-85f0-3f32-86d7-8e6a2403d38c",
    "path" : "\/usr\/lib\/system\/libsystem_pthread.dylib",
    "name" : "libsystem_pthread.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703453200384,
    "size" : 557056,
    "uuid" : "3e9a5bfa-50c0-3a96-9291-4826c62d1182",
    "path" : "\/usr\/lib\/system\/libsystem_c.dylib",
    "name" : "libsystem_c.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703548911616,
    "CFBundleShortVersionString" : "2.0",
    "CFBundleIdentifier" : "com.apple.CoreGraphics",
    "size" : 8986597,
    "uuid" : "50335b4a-4c62-36dc-a380-6e5cfb5a8427",
    "path" : "\/System\/Library\/Frameworks\/CoreGraphics.framework\/Versions\/A\/CoreGraphics",
    "name" : "CoreGraphics",
    "CFBundleVersion" : "1774.0.4.3"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703455035392,
    "CFBundleShortVersionString" : "6.9",
    "CFBundleIdentifier" : "com.apple.CoreFoundation",
    "size" : 4820989,
    "uuid" : "c71c408a-6a88-3cd0-aebf-9012bc196571",
    "path" : "\/System\/Library\/Frameworks\/CoreFoundation.framework\/Versions\/A\/CoreFoundation",
    "name" : "CoreFoundation",
    "CFBundleVersion" : "2048.1.403"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703450644480,
    "size" : 270329,
    "uuid" : "60634ae0-7323-3ad8-81e8-faf7ba2f33b1",
    "path" : "\/usr\/lib\/libobjc.A.dylib",
    "name" : "libobjc.A.dylib"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703511285760,
    "CFBundleShortVersionString" : "6.9",
    "CFBundleIdentifier" : "com.apple.AppKit",
    "size" : 20979712,
    "uuid" : "70a55260-7bb1-3c07-aac3-402d42fa9913",
    "path" : "\/System\/Library\/Frameworks\/AppKit.framework\/Versions\/C\/AppKit",
    "name" : "AppKit",
    "CFBundleVersion" : "2487"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703599460352,
    "CFBundleShortVersionString" : "1.11",
    "CFBundleIdentifier" : "com.apple.QuartzCore",
    "size" : 3817460,
    "uuid" : "b67c66ab-c1f1-3094-b36f-a64a99b0d585",
    "path" : "\/System\/Library\/Frameworks\/QuartzCore.framework\/Versions\/A\/QuartzCore",
    "name" : "QuartzCore",
    "CFBundleVersion" : "1049.40"
  },
  {
    "source" : "P",
    "arch" : "x86_64",
    "base" : 140703636946944,
    "CFBundleShortVersionString" : "2.1.1",
    "CFBundleIdentifier" : "com.apple.HIToolbox",
    "size" : 2736117,
    "uuid" : "ad043d3b-2199-381b-96f2-2d827bae0c57",
    "path" : "\/System\/Library\/Frameworks\/Carbon.framework\/Versions\/A\/Frameworks\/HIToolbox.framework\/Versions\/A\/HIToolbox",
    "name" : "HIToolbox"
  }
],
  "sharedCache" : {
  "base" : 140703450218496,
  "size" : 21474836480,
  "uuid" : "fb8ba21b-013a-3f11-b51e-5d5b4271240d"
},
  "vmSummary" : "ReadOnly portion of Libraries: Total=473.0M resident=0K(0%) swapped_out_or_unallocated=473.0M(100%)\nWritable regions: Total=959.4M written=0K(0%) resident=0K(0%) swapped_out=0K(0%) unallocated=959.4M(100%)\n\n                                VIRTUAL   REGION \nREGION TYPE                        SIZE    COUNT (non-coalesced) \n===========                     =======  ======= \nAccelerate framework               128K        1 \nActivity Tracing                   256K        1 \nCG image                            36K        3 \nCG raster data                     376K        2 \nColorSync                          236K       30 \nCoreAnimation                     35.6M       57 \nCoreGraphics                        16K        3 \nCoreUI image data                  912K        6 \nFoundation                          16K        1 \nKernel Alloc Once                    8K        1 \nMALLOC                           735.0M       56 \nMALLOC guard page                  192K       12 \nRosetta Arena                     4096K        2 \nRosetta Generic                   1392K      345 \nRosetta IndirectBranch            1024K        1 \nRosetta JIT                      128.0M        1 \nRosetta Return Stack               260K       26 \nRosetta Thread Context             260K       26 \nSTACK GUARD                         32K        8 \nStack                             14.2M       13 \nStack Guard                       56.0M        5 \nVM_ALLOCATE                       21.9M      150 \nVM_ALLOCATE (reserved)              56K       10         reserved VM address space (unallocated)\n__CTF                               824        1 \n__DATA                            20.4M      443 \n__DATA_CONST                      18.2M      217 \n__DATA_DIRTY                       810K      111 \n__FONT_DATA                        2352        1 \n__LINKEDIT                       142.1M       81 \n__LLVM                            10.4M        5 \n__OBJC_RO                         70.5M        1 \n__OBJC_RW                         2151K        2 \n__TEXT                           330.9M      456 \ndyld private memory               4360K        4 \nmapped file                        7.3G      803 \nshared memory                      820K       19 \nunshared pmap                     13.0M        8 \n===========                     =======  ======= \nTOTAL                              8.8G     2912 \nTOTAL, minus reserved VM space     8.8G     2912 \n",
  "legacyInfo" : {
  "threadTriggered" : {
    "queue" : "com.apple.main-thread"
  }
},
  "logWritingSignature" : "f09f25895bbfb309781699320c15cce1131b1c6a",
  "trialInfo" : {
  "rollouts" : [
    {
      "rolloutId" : "62699e1ec1ff2978b47f6c3b",
      "factorPackIds" : {
        "SIRI_FIND_MY_CONFIGURATION_FILES" : "631f72d1de559130376df1fb"
      },
      "deploymentId" : 240000023
    },
    {
      "rolloutId" : "62c751b6bcb0435c2153fe92",
      "factorPackIds" : {
        "SIRI_UNDERSTANDING_ASR_ASSISTANT" : "64e9261da2092a0860ebdf8c"
      },
      "deploymentId" : 240000322
    }
  ],
  "experiments" : [

  ]
},
  "reportNotes" : [
  "PC register does not match crashing frame (0x0 vs 0x7FF8A3A9EA78)"
]
}

Model: MacBookPro17,1, BootROM 10151.1.1, proc 8:4:4 processors, 16 GB, SMC
Graphics: Apple M1, Apple M1, Built-In
Display: Color LCD, 2560 x 1600 Retina, Main, MirrorOff, Online
Display: DELL U2419HC, 1920 x 1080 (1080p FHD - Full High Definition), MirrorOff, Online
Memory Module: LPDDR4, Hynix
AirPort: spairport_wireless_card_type_wifi (0x14E4, 0x4378), wl0: Jul  8 2023 18:08:48 version 18.20.438.0.7.8.162 FWID 01-f7533da5
AirPort:
Bluetooth: Version (null), 0 services, 0 devices, 0 incoming serial ports
Network Service: Wi-Fi, AirPort, en0
USB Device: USB31Bus
USB Device: hub_device
USB Device: hub_device
USB Device: USB Receiver
USB Device: composite_device
USB Device: USB31Bus
USB Device: USB3.1 Hub
USB Device: USB3.0 Card Reader
USB Device: USB2.1 Hub
USB Device: USB 2.0 Hub
USB Device: Generic Billboard Device
USB Device: SDM450-MTP _SN:CA7041D2
Thunderbolt Bus: MacBook Pro, Apple Inc.
Thunderbolt Bus: MacBook Pro, Apple Inc.
``
