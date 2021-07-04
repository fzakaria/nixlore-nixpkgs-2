From: "alufers" <alufers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Sun, 04 Jul 2021 13:12:33 +0000
Message-ID: <126285.c873587917@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-873587917
X-GitHub-Login: alufers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Sorry for not responding, I was away for a moment.
This is the backtrace from gdb.
```gdb
(webrtc_voice_engine.cc:496): Stereo swapping enabled? 0
(webrtc_voice_engine.cc:501): NetEq capacity is 200
(webrtc_voice_engine.cc:507): NetEq fast mode? 0
(webrtc_voice_engine.cc:513): NetEq minimum delay is 0
(webrtc_voice_engine.cc:519): NetEq handle reordered packets? 0
(webrtc_voice_engine.cc:539): Experimental ns is enabled? 0
(webrtc_voice_engine.cc:590): NS set to 1
(webrtc_voice_engine.cc:594): Typing detection is enabled? 1
(audio_processing_impl.cc:658): Highpass filter activated: 0
[New Thread 0x7fffc2c7a640 (LWP 5738)]

Thread 28 ".telegram-deskt" received signal SIGILL, Illegal instruction.
[Switching to Thread 0x7fffc347b640 (LWP 5735)]
0x0000000000767d1d in free.cold ()
(gdb) bt
#0  0x0000000000767d1d in free.cold ()
#1  0x00000000024f3b45 in webrtc::rnn_vad::SpectralFeaturesExtractor::~SpectralFeaturesExtractor() ()
#2  0x00000000024f2490 in webrtc::rnn_vad::FeaturesExtractor::~FeaturesExtractor() ()
#3  0x00007ffff7ea271c in webrtc::VadWithLevel::~VadWithLevel() () from /nix/store/zipahp4p660vpin869r71v2lk0q6cak4-libtgvoip-unstable-2020-03-02/lib/libtgvoip.so.2
#4  0x00007ffff7ebd484 in webrtc::GainController2::ApplyConfig(webrtc::AudioProcessing::Config::GainController2 const&) () from /nix/store/zipahp4p660vpin869r71v2lk0q6cak4-libtgvoip-unstable-2020-03-02/lib/libtgvoip.so.2
#5  0x00007ffff7eb80e0 in webrtc::AudioProcessingImpl::ApplyConfig(webrtc::AudioProcessing::Config const&) () from /nix/store/zipahp4p660vpin869r71v2lk0q6cak4-libtgvoip-unstable-2020-03-02/lib/libtgvoip.so.2
#6  0x00000000024d554d in cricket::WebRtcVoiceEngine::ApplyOptions(cricket::AudioOptions const&) ()
#7  0x00000000024d7cd7 in cricket::WebRtcVoiceEngine::Init() ()
#8  0x0000000002490b21 in cricket::CompositeMediaEngine::Init() ()
#9  0x000000000243827d in cricket::ChannelManager::Create(std::unique_ptr<cricket::MediaEngineInterface, std::default_delete<cricket::MediaEngineInterface> >, std::unique_ptr<cricket::DataEngineInterface, std::default_delete<cricket::DataEngineInterface> >, bool, rtc::Thread*, rtc::Thread*) ()
#10 0x0000000002185629 in tgcalls::GroupInstanceCustomInternal::start()::{lambda()#3}::operator()() ()
#11 0x0000000002419d42 in webrtc::webrtc_new_closure_impl::ClosureTask<rtc::Thread::Send(rtc::Location const&, rtc::MessageHandler*, unsigned int, rtc::MessageData*)::{lambda()#1}>::Run() ()
#12 0x0000000002419cd7 in rtc::Thread::QueuedTaskHandler::OnMessage(rtc::Message*) ()
#13 0x000000000241c321 in rtc::Thread::Dispatch(rtc::Message*) ()
#14 0x000000000241c01d in rtc::Thread::ProcessMessages(int) ()
#15 0x000000000241c1b4 in rtc::Thread::PreRun(void*) ()
#16 0x00007ffff0725e9e in start_thread () from /nix/store/ikl21vjfq900ccbqg1xasp83kadw6q8y-glibc-2.32-46/lib/libpthread.so.0
#17 0x00007fffed77149f in clone () from /nix/store/ikl21vjfq900ccbqg1xasp83kadw6q8y-glibc-2.32-46/lib/libc.so.6
```
FYI: If you really need voice calls to work you can use the flatpack version on Telegram, there it works no problem.
