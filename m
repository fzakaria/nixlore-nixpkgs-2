From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitLab segfaults with Puma
Date: Fri, 12 Mar 2021 06:39:47 +0000
Message-ID: <116026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116026
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use the [gitlab-cert-auth](https://github.com/nyantec/gitlab-cert-auth) JWT token provider. Since the switch to Puma, the gitlab service crashes when the sign-in page is rendered.

    Logs
<pre>
        `
Mar 08 13:19:16 lab puma[30181]: I, [2021-03-08T13:19:16.767642 #30181]  INFO -- : Started GET "/users/auth/jwt/callback?jwt=[FILTERED]" for 2a0f:4ac0:42::1 at 2021-03-08 13:19:16 +0000
Mar 08 13:19:16 lab puma[30181]: I, [2021-03-08T13:19:16.803328 #30181]  INFO -- : Processing by OmniauthCallbacksController#jwt as HTML
Mar 08 13:19:16 lab puma[30181]: I, [2021-03-08T13:19:16.803517 #30181]  INFO -- :   Parameters: {"jwt"=>"[FILTERED]"}
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/views/layouts/devise.html.haml:2: [BUG] Segmentation fault at 0x0000000000000018
Mar 08 13:19:17 lab puma[30181]: ruby 2.7.2p137 (2020-10-01) [x86_64-linux]
Mar 08 13:19:17 lab puma[30181]: -- Control frame information -----------------------------------------------
Mar 08 13:19:17 lab puma[30181]: c:0168 p:---- s:1140 e:001139 CFUNC  :build_class
Mar 08 13:19:17 lab puma[30181]: c:0167 p:0060 s:1133 e:001130 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/views/layouts/devise.html.haml:2
Mar 08 13:19:17 lab puma[30181]: c:0166 p:0038 s:1109 e:001108 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0165 p:0023 s:1097 e:001096 BLOCK  /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0164 p:0034 s:1094 e:001093 METHOD /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0163 p:0024 s:1088 e:001087 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0162 p:0021 s:1083 e:001082 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0161 p:0054 s:1074 e:001073 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0160 p:0012 s:1063 E:002450 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0159 p:0048 s:1055 e:001054 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0158 p:0020 s:1048 e:001047 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0157 p:0023 s:1042 e:001041 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0156 p:0009 s:1036 e:001035 BLOCK  /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0155 p:0089 s:1032 e:001031 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0154 p:0051 s:1024 e:001023 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0153 p:0044 s:1014 e:001013 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0152 p:0015 s:1009 e:001008 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0151 p:0010 s:1004 e:001003 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0150 p:0015 s:0999 e:000998 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0149 p:0018 s:0994 e:000993 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstra
Mar 08 13:19:17 lab puma[30181]: c:0148 p:0033 s:0986 e:000985 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0147 p:0010 s:0981 e:000980 BLOCK  /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0146 p:0003 s:0978 e:000977 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0145 p:0028 s:0975 e:000974 METHOD /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/ruby/2.7.0/benchmark.rb:308
Mar 08 13:19:17 lab puma[30181]: c:0144 p:0006 s:0970 e:000968 METHOD /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0143 p:0013 s:0965 e:000964 BLOCK  /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0142 p:0002 s:0962 e:000961 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0141 p:0066 s:0958 e:000957 METHOD /nix/store/x5m5ia9ddrqd4n9dbps8mc04kfhmxf48-ruby2.7.2-activerecord-6.0.3.4/lib/ruby/gems/2.7.0/gems/activerecord-6.0.3.4/lib/ac
Mar 08 13:19:17 lab puma[30181]: c:0140 p:0029 s:0951 e:000950 METHOD /nix/store/10n4fxbzk30km8wf1kahakf8wyspjrwb-ruby2.7.2-elasticsearch-rails-6.1.1/lib/ruby/gems/2.7.0/gems/elasticsearch-rails-6.
Mar 08 13:19:17 lab puma[30181]: c:0139 p:0008 s:0944 e:000942 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0138 p:0008 s:0937 e:000936 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:125
Mar 08 13:19:17 lab puma[30181]: c:0137 p:0089 s:0932 e:000931 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/concerns/authenticates_with_two_facto
Mar 08 13:19:17 lab puma[30181]: c:0136 p:0057 s:0927 e:000926 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/omniauth_callbacks_controller.rb:170
Mar 08 13:19:17 lab puma[30181]: c:0135 p:0161 s:0920 e:000919 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/omniauth_callbacks_controller.rb:130
Mar 08 13:19:17 lab puma[30181]: c:0134 p:0020 s:0912 e:000911 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/omniauth_callbacks_controller.rb:17
Mar 08 13:19:17 lab puma[30181]: c:0133 p:0010 s:0908 e:000907 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0132 p:0009 s:0902 e:000901 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstra
Mar 08 13:19:17 lab puma[30181]: c:0131 p:0024 s:0896 e:000895 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0130 p:0009 s:0891 e:000890 BLOCK  /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstra
Mar 08 13:19:17 lab puma[30181]: c:0129 p:0048 s:0888 e:000886 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0128 p:0008 s:0878 e:000877 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/ee/lib/gitlab/ip_address_state.rb:10
Mar 08 13:19:17 lab puma[30181]: c:0127 p:0027 s:0873 e:000872 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/ee/app/controllers/ee/application_controller.rb:44
Mar 08 13:19:17 lab puma[30181]: c:0126 p:0127 s:0868 e:000867 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0125 p:0017 s:0859 e:000858 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:482
Mar 08 13:19:17 lab puma[30181]: c:0124 p:0127 s:0854 e:000853 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0123 p:0013 s:0845 e:000844 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/session.rb:11
Mar 08 13:19:17 lab puma[30181]: c:0122 p:0030 s:0839 e:000838 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:473
Mar 08 13:19:17 lab puma[30181]: c:0121 p:0127 s:0834 e:000833 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0120 p:0013 s:0825 e:000824 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/i18n.rb:73
Mar 08 13:19:17 lab puma[30181]: c:0119 p:0014 s:0819 e:000818 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/i18n.rb:79
Mar 08 13:19:17 lab puma[30181]: c:0118 p:0022 s:0813 e:000812 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:467
Mar 08 13:19:17 lab puma[30181]: c:0117 p:0127 s:0808 e:000807 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0116 p:0082 s:0799 e:000798 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/error_tracking.rb:52
Mar 08 13:19:17 lab puma[30181]: c:0115 p:0022 s:0792 e:000791 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:532
Mar 08 13:19:17 lab puma[30181]: c:0114 p:0127 s:0787 e:000786 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0113 p:0019 s:0778 e:000777 METHOD /nix/store/f9jff5bm58gqgmgzp13zp9bxfvbdv8z6-ruby2.7.2-marginalia-1.10.0/lib/ruby/gems/2.7.0/gems/marginalia-1.10.0/lib/marginal
Mar 08 13:19:17 lab puma[30181]: c:0112 p:0127 s:0774 e:000773 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0111 p:0051 s:0765 e:000764 BLOCK  /nix/store/j2x08nk10pnzcbqrllhkhgm8nxi6vyva-ruby2.7.2-sentry-raven-3.0.4/lib/ruby/gems/2.7.0/gems/sentry-raven-3.0.4/lib/raven/ [FINISH]
Mar 08 13:19:17 lab puma[30181]: c:0110 p:---- s:0760 e:000759 CFUNC  :instance_exec
Mar 08 13:19:17 lab puma[30181]: c:0109 p:0127 s:0754 e:000753 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0108 p:0003 s:0745 e:000744 BLOCK  /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:460
Mar 08 13:19:17 lab puma[30181]: c:0107 p:0003 s:0742 e:000741 BLOCK  /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/application_context.rb:56
Mar 08 13:19:17 lab puma[30181]: c:0106 p:0015 s:0739 e:000738 METHOD /nix/store/bwqwi09ihb5pqx29kr4pb1cjs75n3pxw-ruby2.7.2-gitlab-labkit-0.14.0/lib/ruby/gems/2.7.0/gems/gitlab-labkit-0.14.0/lib/la
Mar 08 13:19:17 lab puma[30181]: c:0105 p:0019 s:0733 e:000732 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/application_context.rb:56
Mar 08 13:19:17 lab puma[30181]: c:0104 p:0021 s:0729 e:000728 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/application_context.rb:22
Mar 08 13:19:17 lab puma[30181]: c:0103 p:0042 s:0722 E:002608 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:451
Mar 08 13:19:17 lab puma[30181]: c:0102 p:0127 s:0717 e:000716 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0101 p:0124 s:0708 E:0022c8 METHOD /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0100 p:0006 s:0699 E:002248 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstra
Mar 08 13:19:17 lab puma[30181]: c:0099 p:0008 s:0694 e:000693 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0098 p:0009 s:0688 e:000687 BLOCK  /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0097 p:0010 s:0684 e:000683 BLOCK  /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0096 p:0022 s:0681 e:000680 METHOD /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0095 p:0023 s:0673 e:000672 METHOD /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0094 p:0095 s:0667 e:000666 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0093 p:0017 s:0661 e:000660 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0092 p:0026 s:0656 e:000655 METHOD /nix/store/x5m5ia9ddrqd4n9dbps8mc04kfhmxf48-ruby2.7.2-activerecord-6.0.3.4/lib/ruby/gems/2.7.0/gems/activerecord-6.0.3.4/lib/ac
Mar 08 13:19:17 lab puma[30181]: c:0091 p:0077 s:0650 e:000649 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstra
Mar 08 13:19:17 lab puma[30181]: c:0090 p:0062 s:0643 e:000642 METHOD /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0089 p:0017 s:0637 e:000636 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0088 p:0034 s:0630 e:000629 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0087 p:0010 s:0623 e:000622 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0086 p:0036 s:0615 e:000614 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0085 p:0007 s:0607 e:000606 BLOCK  /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0084 p:0026 s:0602 e:000601 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0083 p:0111 s:0597 e:000596 BLOCK  /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action [FINISH]
Mar 08 13:19:17 lab puma[30181]: c:0082 p:---- s:0585 e:000584 CFUNC  :each
Mar 08 13:19:17 lab puma[30181]: c:0081 p:0008 s:0581 e:000580 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0080 p:0042 s:0576 e:000575 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0079 p:0012 s:0570 e:000569 METHOD /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strat
Mar 08 13:19:17 lab puma[30181]: c:0078 p:0013 s:0565 e:000564 METHOD /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strat
Mar 08 13:19:17 lab puma[30181]: c:0077 p:0004 s:0561 e:000560 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/omni_auth/strategies/jwt.rb:69
Mar 08 13:19:17 lab puma[30181]: c:0076 p:0103 s:0556 e:000555 METHOD /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strat
Mar 08 13:19:17 lab puma[30181]: c:0075 p:0128 s:0552 e:000551 METHOD /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strat
Mar 08 13:19:17 lab puma[30181]: c:0074 p:0007 s:0546 e:000545 METHOD /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strat
Mar 08 13:19:17 lab puma[30181]: c:0073 p:0024 s:0541 e:000540 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/elasticsearch_rack_middleware.rb:1
Mar 08 13:19:17 lab puma[30181]: c:0072 p:0128 s:0535 e:000534 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/rails_queue_duration.rb:33
Mar 08 13:19:17 lab puma[30181]: c:0071 p:0008 s:0526 e:000525 BLOCK  /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/rack_middleware.rb:16
Mar 08 13:19:17 lab puma[30181]: c:0070 p:0040 s:0523 e:000522 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/transaction.rb:56
Mar 08 13:19:17 lab puma[30181]: c:0069 p:0020 s:0519 e:000518 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/rack_middleware.rb:16
Mar 08 13:19:17 lab puma[30181]: c:0068 p:0020 s:0511 e:000510 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/request_profiler/middleware.rb:17
Mar 08 13:19:17 lab puma[30181]: c:0067 p:0038 s:0506 e:000505 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/jira/middleware.rb:19
Mar 08 13:19:17 lab puma[30181]: c:0066 p:0035 s:0501 e:000500 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/go.rb:20
Mar 08 13:19:17 lab puma[30181]: c:0065 p:0055 s:0495 e:000494 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/etag_caching/middleware.rb:21
Mar 08 13:19:17 lab puma[30181]: c:0064 p:0007 s:0485 e:000484 METHOD /nix/store/093ylskvfsj1k3hjxbb6f24jgi87x5wx-ruby2.7.2-batch-loader-1.4.0/lib/ruby/gems/2.7.0/gems/batch-loader-1.4.0/lib/batch_
Mar 08 13:19:17 lab puma[30181]: c:0063 p:0024 s:0480 e:000479 METHOD /nix/store/lz8qp824m469qxgms244j5q77j8lk2ky-ruby2.7.2-rack-attack-6.3.0/lib/ruby/gems/2.7.0/gems/rack-attack-6.3.0/lib/rack/att
Mar 08 13:19:17 lab puma[30181]: c:0062 p:0092 s:0474 e:000473 METHOD /nix/store/zzwcdp3k85i0i1rr571qd3z2zgzljyjh-ruby2.7.2-apollo_upload_server-2.0.2/lib/ruby/gems/2.7.0/gems/apollo_upload_server-
Mar 08 13:19:17 lab puma[30181]: c:0061 p:0028 s:0466 e:000465 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/multipart.rb:172
Mar 08 13:19:17 lab puma[30181]: c:0060 p:0151 s:0458 e:000457 METHOD /nix/store/lz8qp824m469qxgms244j5q77j8lk2ky-ruby2.7.2-rack-attack-6.3.0/lib/ruby/gems/2.7.0/gems/rack-attack-6.3.0/lib/rack/att
Mar 08 13:19:17 lab puma[30181]: c:0059 p:0017 s:0452 e:000451 BLOCK  /nix/store/bc0xscbz61b938ffgbvn4hgk3d1ass5g-ruby2.7.2-warden-1.2.8/lib/ruby/gems/2.7.0/gems/warden-1.2.8/lib/warden/manager.rb: [FINISH]
Mar 08 13:19:17 lab puma[30181]: c:0058 p:---- s:0449 e:000448 CFUNC  :catch
Mar 08 13:19:17 lab puma[30181]: c:0057 p:0057 s:0444 e:000443 METHOD /nix/store/bc0xscbz61b938ffgbvn4hgk3d1ass5g-ruby2.7.2-warden-1.2.8/lib/ruby/gems/2.7.0/gems/warden-1.2.8/lib/warden/manager.rb:
Mar 08 13:19:17 lab puma[30181]: c:0056 p:0208 s:0438 e:000437 METHOD /nix/store/a30sh4fws6cxqjczhs0npyfj5zn8dh5q-ruby2.7.2-rack-cors-1.0.6/lib/ruby/gems/2.7.0/gems/rack-cors-1.0.6/lib/rack/cors.rb
Mar 08 13:19:17 lab puma[30181]: c:0055 p:0035 s:0424 e:000423 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/tempfile_reaper.r
Mar 08 13:19:17 lab puma[30181]: c:0054 p:0007 s:0415 e:000414 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/etag.rb:27
Mar 08 13:19:17 lab puma[30181]: c:0053 p:0048 s:0404 e:000403 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/conditional_get.r
Mar 08 13:19:17 lab puma[30181]: c:0052 p:0007 s:0395 e:000394 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/head.rb:12
Mar 08 13:19:17 lab puma[30181]: c:0051 p:0026 s:0387 e:000386 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0050 p:0120 s:0374 e:000373 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/read_only/controller.rb:50
Mar 08 13:19:17 lab puma[30181]: c:0049 p:0033 s:0370 e:000369 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/read_only.rb:18
Mar 08 13:19:17 lab puma[30181]: c:0048 p:0026 s:0365 e:000364 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/session/abstract/
Mar 08 13:19:17 lab puma[30181]: c:0047 p:0005 s:0354 e:000353 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/session/abstract/
Mar 08 13:19:17 lab puma[30181]: c:0046 p:0026 s:0349 e:000348 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0045 p:0007 s:0339 e:000338 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/same_site_cookies.rb:27
Mar 08 13:19:17 lab puma[30181]: c:0044 p:0008 s:0328 e:000327 BLOCK  /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0043 p:0024 s:0325 e:000324 METHOD /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/
Mar 08 13:19:17 lab puma[30181]: c:0042 p:0009 s:0316 e:000315 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0041 p:0023 s:0309 e:000308 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/handle_malformed_strings.rb:21
Mar 08 13:19:17 lab puma[30181]: c:0040 p:0033 s:0304 e:000303 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0039 p:0026 s:0298 e:000297 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0038 p:0026 s:0287 e:000286 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0037 p:0026 s:0280 e:000279 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/basic_health_check.rb:25
Mar 08 13:19:17 lab puma[30181]: c:0036 p:0041 s:0274 e:000273 METHOD /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/rack
Mar 08 13:19:17 lab puma[30181]: c:0035 p:0048 s:0264 e:000263 METHOD /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/rack
Mar 08 13:19:17 lab puma[30181]: c:0034 p:0052 s:0258 e:000257 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0033 p:0007 s:0252 e:000251 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/handle_ip_spoof_attack_error.rb
Mar 08 13:19:17 lab puma[30181]: c:0032 p:0122 s:0246 e:000245 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/request_context.rb:23
Mar 08 13:19:17 lab puma[30181]: c:0031 p:0019 s:0240 e:000239 METHOD /nix/store/72g2a5174xyv5s2989gcq58xrnfwlp0p-ruby2.7.2-request_store-1.5.0/lib/ruby/gems/2.7.0/gems/request_store-1.5.0/lib/requ
Mar 08 13:19:17 lab puma[30181]: c:0030 p:0092 s:0233 e:000232 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/method_override.r
Mar 08 13:19:17 lab puma[30181]: c:0029 p:0020 s:0227 e:000226 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/runtime.rb:22
Mar 08 13:19:17 lab puma[30181]: c:0028 p:0008 s:0217 e:000216 BLOCK  /nix/store/xbb1nbcdz6r6mrri8xmm1x3nsmc4vb85-ruby2.7.2-rack-timeout-0.5.2/lib/ruby/gems/2.7.0/gems/rack-timeout-0.5.2/lib/rack/t
Mar 08 13:19:17 lab puma[30181]: c:0027 p:0056 s:0213 E:000da0 METHOD /nix/store/xbb1nbcdz6r6mrri8xmm1x3nsmc4vb85-ruby2.7.2-rack-timeout-0.5.2/lib/ruby/gems/2.7.0/gems/rack-timeout-0.5.2/lib/rack/t
Mar 08 13:19:17 lab puma[30181]: c:0026 p:0431 s:0205 E:0020c8 METHOD /nix/store/xbb1nbcdz6r6mrri8xmm1x3nsmc4vb85-ruby2.7.2-rack-timeout-0.5.2/lib/ruby/gems/2.7.0/gems/rack-timeout-0.5.2/lib/rack/t
Mar 08 13:19:17 lab puma[30181]: c:0025 p:0033 s:0188 e:000187 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/config/initializers/fix_local_cache_middleware.rb:9
Mar 08 13:19:17 lab puma[30181]: c:0024 p:0014 s:0181 e:000180 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0023 p:0007 s:0173 e:000172 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/sendfile.rb:110
Mar 08 13:19:17 lab puma[30181]: c:0022 p:0014 s:0161 e:000160 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0021 p:0069 s:0155 e:000154 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/requests_rack_middleware.rb:76
Mar 08 13:19:17 lab puma[30181]: c:0020 p:0008 s:0142 e:000141 BLOCK  /nix/store/bwqwi09ihb5pqx29kr4pb1cjs75n3pxw-ruby2.7.2-gitlab-labkit-0.14.0/lib/ruby/gems/2.7.0/gems/gitlab-labkit-0.14.0/lib/la
Mar 08 13:19:17 lab puma[30181]: c:0019 p:0015 s:0139 e:000138 METHOD /nix/store/bwqwi09ihb5pqx29kr4pb1cjs75n3pxw-ruby2.7.2-gitlab-labkit-0.14.0/lib/ruby/gems/2.7.0/gems/gitlab-labkit-0.14.0/lib/la
Mar 08 13:19:17 lab puma[30181]: c:0018 p:0040 s:0133 e:000132 METHOD /nix/store/bwqwi09ihb5pqx29kr4pb1cjs75n3pxw-ruby2.7.2-gitlab-labkit-0.14.0/lib/ruby/gems/2.7.0/gems/gitlab-labkit-0.14.0/lib/la
Mar 08 13:19:17 lab puma[30181]: c:0017 p:0038 s:0128 e:000127 METHOD /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action
Mar 08 13:19:17 lab puma[30181]: c:0016 p:0066 s:0122 e:000121 METHOD /nix/store/j2x08nk10pnzcbqrllhkhgm8nxi6vyva-ruby2.7.2-sentry-raven-3.0.4/lib/ruby/gems/2.7.0/gems/sentry-raven-3.0.4/lib/raven/
Mar 08 13:19:17 lab puma[30181]: c:0015 p:0016 s:0114 e:000113 METHOD /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/engi [FINISH]
Mar 08 13:19:17 lab puma[30181]: c:0014 p:---- s:0108 e:000107 CFUNC  :public_send
Mar 08 13:19:17 lab puma[30181]: c:0013 p:0024 s:0102 e:000101 METHOD /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/rail
Mar 08 13:19:17 lab puma[30181]: c:0012 p:0007 s:0095 e:000094 METHOD /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/release_env.rb:12
Mar 08 13:19:17 lab puma[30181]: c:0011 p:0132 s:0090 e:000089 BLOCK  /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/urlmap.rb:74 [FINISH]
Mar 08 13:19:17 lab puma[30181]: c:0010 p:---- s:0081 e:000080 CFUNC  :each
Mar 08 13:19:17 lab puma[30181]: c:0009 p:0136 s:0077 e:000076 METHOD /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/urlmap.rb:58
Mar 08 13:19:17 lab puma[30181]: c:0008 p:0028 s:0065 e:000064 METHOD /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/configuration.rb:
Mar 08 13:19:17 lab puma[30181]: c:0007 p:0008 s:0060 e:000059 BLOCK  /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/request.rb:76
Mar 08 13:19:17 lab puma[30181]: c:0006 p:0023 s:0057 e:000056 METHOD /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/thread_pool.rb:33
Mar 08 13:19:17 lab puma[30181]: c:0005 p:0274 s:0052 e:000051 METHOD /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/request.rb:75
Mar 08 13:19:17 lab puma[30181]: c:0004 p:0123 s:0032 e:000031 METHOD /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/server.rb:431 [FINISH]
Mar 08 13:19:17 lab puma[30181]: c:0003 p:---- s:0020 e:000019 IFUNC
Mar 08 13:19:17 lab puma[30181]: c:0002 p:0094 s:0017 e:000014 BLOCK  /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/thread_pool.rb:14 [FINISH]
Mar 08 13:19:17 lab puma[30181]: c:0001 p:---- s:0003 e:000002 (none) [FINISH]
Mar 08 13:19:17 lab puma[30181]: -- Ruby level backtrace information ----------------------------------------
Mar 08 13:19:17 lab puma[30181]: /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/thread_pool.rb:145:in `block in spawn_thread'
Mar 08 13:19:17 lab puma[30181]: /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/server.rb:431:in `process_client'
Mar 08 13:19:17 lab puma[30181]: /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/request.rb:75:in `handle_request'
Mar 08 13:19:17 lab puma[30181]: /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/thread_pool.rb:337:in `with_force_shutdown'
Mar 08 13:19:17 lab puma[30181]: /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/request.rb:76:in `block in handle_request'
Mar 08 13:19:17 lab puma[30181]: /nix/store/5izw4zar8vcv3lp6v0ingbxl01lhiw6p-ruby2.7.2-puma-5.1.1/lib/ruby/gems/2.7.0/gems/puma-5.1.1/lib/puma/configuration.rb:246:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/urlmap.rb:58:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/urlmap.rb:58:in `each'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/urlmap.rb:74:in `block in call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/release_env.rb:12:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/railtie.rb:190:in `method_missing'
Mar 08 13:19:17 lab puma[30181]: /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/railtie.rb:190:in `public_send'
Mar 08 13:19:17 lab puma[30181]: /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/engine.rb:527:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/j2x08nk10pnzcbqrllhkhgm8nxi6vyva-ruby2.7.2-sentry-raven-3.0.4/lib/ruby/gems/2.7.0/gems/sentry-raven-3.0.4/lib/raven/integrations/rack.rb:51:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/request_id.rb:27:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/bwqwi09ihb5pqx29kr4pb1cjs75n3pxw-ruby2.7.2-gitlab-labkit-0.14.0/lib/ruby/gems/2.7.0/gems/gitlab-labkit-0.14.0/lib/labkit/middleware/rack.rb:18:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/bwqwi09ihb5pqx29kr4pb1cjs75n3pxw-ruby2.7.2-gitlab-labkit-0.14.0/lib/ruby/gems/2.7.0/gems/gitlab-labkit-0.14.0/lib/labkit/context.rb:33:in `with_context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/bwqwi09ihb5pqx29kr4pb1cjs75n3pxw-ruby2.7.2-gitlab-labkit-0.14.0/lib/ruby/gems/2.7.0/gems/gitlab-labkit-0.14.0/lib/labkit/middleware/rack.rb:19:in `block in call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/requests_rack_middleware.rb:76:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/host_authorization.rb:76:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/sendfile.rb:110:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/executor.rb:14:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/config/initializers/fix_local_cache_middleware.rb:9:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/xbb1nbcdz6r6mrri8xmm1x3nsmc4vb85-ruby2.7.2-rack-timeout-0.5.2/lib/ruby/gems/2.7.0/gems/rack-timeout-0.5.2/lib/rack/timeout/core.rb:122:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/xbb1nbcdz6r6mrri8xmm1x3nsmc4vb85-ruby2.7.2-rack-timeout-0.5.2/lib/ruby/gems/2.7.0/gems/rack-timeout-0.5.2/lib/rack/timeout/support/timeout.rb:19:in `timeout'
Mar 08 13:19:17 lab puma[30181]: /nix/store/xbb1nbcdz6r6mrri8xmm1x3nsmc4vb85-ruby2.7.2-rack-timeout-0.5.2/lib/ruby/gems/2.7.0/gems/rack-timeout-0.5.2/lib/rack/timeout/core.rb:123:in `block in call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/runtime.rb:22:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/method_override.rb:24:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/72g2a5174xyv5s2989gcq58xrnfwlp0p-ruby2.7.2-request_store-1.5.0/lib/ruby/gems/2.7.0/gems/request_store-1.5.0/lib/request_store/middleware.rb:19:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/request_context.rb:23:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/handle_ip_spoof_attack_error.rb:25:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/remote_ip.rb:81:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/rack/logger.rb:28:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/6qkrkj1520vahv0s5w9kl0h3r8lcndxm-ruby2.7.2-railties-6.0.3.4/lib/ruby/gems/2.7.0/gems/railties-6.0.3.4/lib/rails/rack/logger.rb:37:in `call_app'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/basic_health_check.rb:25:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/show_exceptions.rb:33:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/debug_exceptions.rb:32:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/actionable_exceptions.rb:18:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/handle_malformed_strings.rb:21:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/callbacks.rb:26:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:101:in `run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/callbacks.rb:27:in `block in call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/same_site_cookies.rb:27:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/middleware/cookies.rb:648:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/session/abstract/id.rb:260:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/session/abstract/id.rb:266:in `context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/read_only.rb:18:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/read_only/controller.rb:50:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/http/content_security_policy.rb:18:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/head.rb:12:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/conditional_get.rb:27:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/etag.rb:27:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/pkig6m5a9p8k1bkdplhihi9bhiy2x441-ruby2.7.2-rack-2.2.3/lib/ruby/gems/2.7.0/gems/rack-2.2.3/lib/rack/tempfile_reaper.rb:15:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/a30sh4fws6cxqjczhs0npyfj5zn8dh5q-ruby2.7.2-rack-cors-1.0.6/lib/ruby/gems/2.7.0/gems/rack-cors-1.0.6/lib/rack/cors.rb:98:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/bc0xscbz61b938ffgbvn4hgk3d1ass5g-ruby2.7.2-warden-1.2.8/lib/ruby/gems/2.7.0/gems/warden-1.2.8/lib/warden/manager.rb:34:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/bc0xscbz61b938ffgbvn4hgk3d1ass5g-ruby2.7.2-warden-1.2.8/lib/ruby/gems/2.7.0/gems/warden-1.2.8/lib/warden/manager.rb:34:in `catch'
Mar 08 13:19:17 lab puma[30181]: /nix/store/bc0xscbz61b938ffgbvn4hgk3d1ass5g-ruby2.7.2-warden-1.2.8/lib/ruby/gems/2.7.0/gems/warden-1.2.8/lib/warden/manager.rb:36:in `block in call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lz8qp824m469qxgms244j5q77j8lk2ky-ruby2.7.2-rack-attack-6.3.0/lib/ruby/gems/2.7.0/gems/rack-attack-6.3.0/lib/rack/attack.rb:111:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/multipart.rb:172:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/zzwcdp3k85i0i1rr571qd3z2zgzljyjh-ruby2.7.2-apollo_upload_server-2.0.2/lib/ruby/gems/2.7.0/gems/apollo_upload_server-2.0.2/lib/apollo_upload_server/middleware.rb:20:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lz8qp824m469qxgms244j5q77j8lk2ky-ruby2.7.2-rack-attack-6.3.0/lib/ruby/gems/2.7.0/gems/rack-attack-6.3.0/lib/rack/attack.rb:97:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/093ylskvfsj1k3hjxbb6f24jgi87x5wx-ruby2.7.2-batch-loader-1.4.0/lib/ruby/gems/2.7.0/gems/batch-loader-1.4.0/lib/batch_loader/middleware.rb:11:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/etag_caching/middleware.rb:21:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/go.rb:20:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/jira/middleware.rb:19:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/request_profiler/middleware.rb:17:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/rack_middleware.rb:16:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/transaction.rb:56:in `run'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/rack_middleware.rb:16:in `block in call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/middleware/rails_queue_duration.rb:33:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/metrics/elasticsearch_rack_middleware.rb:16:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strategy.rb:169:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strategy.rb:189:in `call!'
Mar 08 13:19:17 lab puma[30181]: /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strategy.rb:238:in `callback_call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/omni_auth/strategies/jwt.rb:69:in `callback_phase'
Mar 08 13:19:17 lab puma[30181]: /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strategy.rb:373:in `callback_phase'
Mar 08 13:19:17 lab puma[30181]: /nix/store/39i47vqps4g6dhwg8mm32cci6hm0ahvh-ruby2.7.2-omniauth-1.9.0/lib/ruby/gems/2.7.0/gems/omniauth-1.9.0/lib/omniauth/strategy.rb:420:in `call_app!'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/routing/route_set.rb:834:in `call'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/journey/router.rb:32:in `serve'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/journey/router.rb:32:in `each'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/journey/router.rb:49:in `block in serve'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/routing/mapper.rb:48:in `serve'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/routing/mapper.rb:18:in `block in <class:Constraints>'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/routing/route_set.rb:33:in `serve'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_dispatch/routing/route_set.rb:50:in `dispatch'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal.rb:254:in `dispatch'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal.rb:190:in `dispatch'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/rendering.rb:39:in `process'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstract_controller/base.rb:136:in `process'
Mar 08 13:19:17 lab puma[30181]: /nix/store/x5m5ia9ddrqd4n9dbps8mc04kfhmxf48-ruby2.7.2-activerecord-6.0.3.4/lib/ruby/gems/2.7.0/gems/activerecord-6.0.3.4/lib/active_record/railties/controller_runtime.rb:27:in `process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/params_wrapper.rb:245:in `process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/instrumentation.rb:32:in `process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/notifications.rb:180:in `instrument'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/notifications/instrumenter.rb:24:in `instrument'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/notifications.rb:180:in `block in instrument'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/instrumentation.rb:33:in `block in process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/rescue.rb:22:in `process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstract_controller/callbacks.rb:41:in `process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:139:in `run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:451:in `set_current_context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/application_context.rb:22:in `with_context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/application_context.rb:56:in `use'
Mar 08 13:19:17 lab puma[30181]: /nix/store/bwqwi09ihb5pqx29kr4pb1cjs75n3pxw-ruby2.7.2-gitlab-labkit-0.14.0/lib/ruby/gems/2.7.0/gems/gitlab-labkit-0.14.0/lib/labkit/context.rb:33:in `with_context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/application_context.rb:56:in `block in use'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:460:in `block in set_current_context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `instance_exec'
Mar 08 13:19:17 lab puma[30181]: /nix/store/j2x08nk10pnzcbqrllhkhgm8nxi6vyva-ruby2.7.2-sentry-raven-3.0.4/lib/ruby/gems/2.7.0/gems/sentry-raven-3.0.4/lib/raven/integrations/rails/controller_transaction.rb:7:in `block in included'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/f9jff5bm58gqgmgzp13zp9bxfvbdv8z6-ruby2.7.2-marginalia-1.10.0/lib/ruby/gems/2.7.0/gems/marginalia-1.10.0/lib/marginalia.rb:117:in `record_query_comment'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:532:in `sentry_context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/error_tracking.rb:52:in `with_context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:467:in `set_locale'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/i18n.rb:79:in `with_user_locale'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/i18n.rb:73:in `with_locale'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:473:in `set_session_storage'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/lib/gitlab/session.rb:11:in `with_session'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:482:in `set_current_admin'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:121:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/ee/app/controllers/ee/application_controller.rb:44:in `set_current_ip_address'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/ee/lib/gitlab/ip_address_state.rb:10:in `with'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/callbacks.rb:112:in `block in run_callbacks'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstract_controller/callbacks.rb:42:in `block in process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/rendering.rb:30:in `process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstract_controller/base.rb:195:in `process_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/basic_implicit_render.rb:6:in `send_action'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/omniauth_callbacks_controller.rb:17:in `handle_omniauth'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/omniauth_callbacks_controller.rb:130:in `omniauth_flow'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/omniauth_callbacks_controller.rb:170:in `sign_in_user_flow'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/concerns/authenticates_with_two_factor.rb:34:in `prompt_for_two_factor'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/controllers/application_controller.rb:125:in `render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/instrumentation.rb:43:in `render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/10n4fxbzk30km8wf1kahakf8wyspjrwb-ruby2.7.2-elasticsearch-rails-6.1.1/lib/ruby/gems/2.7.0/gems/elasticsearch-rails-6.1.1/lib/elasticsearch/rails/instrumentation/controller_runtime.rb:20:in `cleanup_view_runtime'
Mar 08 13:19:17 lab puma[30181]: /nix/store/x5m5ia9ddrqd4n9dbps8mc04kfhmxf48-ruby2.7.2-activerecord-6.0.3.4/lib/ruby/gems/2.7.0/gems/activerecord-6.0.3.4/lib/active_record/railties/controller_runtime.rb:34:in `cleanup_view_runtime'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/instrumentation.rb:84:in `cleanup_view_runtime'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/instrumentation.rb:44:in `block in render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/core_ext/benchmark.rb:14:in `ms'
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/ruby/2.7.0/benchmark.rb:308:in `realtime'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/core_ext/benchmark.rb:14:in `block in ms'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/instrumentation.rb:44:in `block (2 levels) in render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/rendering.rb:36:in `render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/abstract_controller/rendering.rb:25:in `render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/renderers.rb:142:in `render_to_body'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/rendering.rb:52:in `render_to_body'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/rendering.rb:103:in `render_to_body'
Mar 08 13:19:17 lab puma[30181]: /nix/store/lgbipc35da6fixs5vp8fqaygrprkl5np-ruby2.7.2-actionpack-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionpack-6.0.3.4/lib/action_controller/metal/streaming.rb:218:in `_render_template'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/rendering.rb:116:in `_render_template'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/base.rb:304:in `in_rendering_context'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/rendering.rb:117:in `block in _render_template'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/renderer/renderer.rb:29:in `render_to_object'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/renderer/renderer.rb:61:in `render_template_to_object'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/renderer/template_renderer.rb:13:in `render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/renderer/template_renderer.rb:56:in `render_template'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/renderer/template_renderer.rb:69:in `render_with_layout'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/template.rb:183:in `render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/template.rb:385:in `instrument_render_template'
Mar 08 13:19:17 lab puma[30181]: /nix/store/nqpzwyli5kqzhk1ds35c4xsb2csn70hl-ruby2.7.2-activesupport-6.0.3.4/lib/ruby/gems/2.7.0/gems/activesupport-6.0.3.4/lib/active_support/notifications.rb:182:in `instrument'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/template.rb:185:in `block in render'
Mar 08 13:19:17 lab puma[30181]: /nix/store/r71jg18h5cgnf3bl7hh71pfi9898mllw-ruby2.7.2-actionview-6.0.3.4/lib/ruby/gems/2.7.0/gems/actionview-6.0.3.4/lib/action_view/base.rb:274:in `_run'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/views/layouts/devise.html.haml:2:in `_app_views_layouts_devise_html_haml___1282352896939373713_245280'
Mar 08 13:19:17 lab puma[30181]: /nix/store/jzpnv0yw0c8wmkiph33jqfxrm6c0mpj7-gitlab-ee-13.8.5/share/gitlab/app/views/layouts/devise.html.haml:2:in `build_class'
Mar 08 13:19:17 lab puma[30181]: -- Machine register context ------------------------------------------------
Mar 08 13:19:17 lab puma[30181]:  RIP: 0x00007f456506c8f6 RBP: 0x0000000000065fcb RSP: 0x00007f454ccd4090
Mar 08 13:19:17 lab puma[30181]:  RAX: 0x0000000000000000 RBX: 0x0000000005e204f0 RCX: 0x0000000000000001
Mar 08 13:19:17 lab puma[30181]:  RDX: 0x0000000000000000 RDI: 0x0000000005e204f0 RSI: 0x0000000000065fcb
Mar 08 13:19:17 lab puma[30181]:   R8: 0x0000000000000000  R9: 0x00000000015c4ff8 R10: 0x0000000000000000
Mar 08 13:19:17 lab puma[30181]:  R11: 0x0000000000000000 R12: 0x0000000000000000 R13: 0x00007f4553671000
Mar 08 13:19:17 lab puma[30181]:  R14: 0x00007f454ccd40c0 R15: 0x0000000000000000 EFL: 0x0000000000010206
Mar 08 13:19:17 lab puma[30181]: -- C level backtrace information -------------------------------------------
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_bugreport+0x557) [0x7f456509b3c7]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0xd2c67) [0x7f4564ec2c67]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x20b9e9) [0x7f4564ffb9e9]
Mar 08 13:19:17 lab puma[30181]: /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libpthread.so.0(__restore_rt+0x0) [0x7f4564dc5700]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_const_lookup+0x16) [0x7f456506c8f6]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x27cf1f) [0x7f456506cf1f]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_const_get+0x1c) [0x7f456506d63c]
Mar 08 13:19:17 lab puma[30181]: /nix/store/sxd2b2gxr0nw57kv11bbkb78byi72plr-ruby2.7.2-hamlit-2.11.0/lib/ruby/gems/2.7.0/gems/hamlit-2.11.0/lib/hamlit/hamlit.so(hamlit_build_class+0x1cf) [0x7f455366f03f]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x284163) [0x7f4565074163]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x290bdc) [0x7f4565080bdc]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_exec+0x5ff) [0x7f4565086e8f]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x2a5c65) [0x7f4565095c65]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x284163) [0x7f4565074163]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x2997cd) [0x7f45650897cd]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x290d13) [0x7f4565080d13]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_exec+0x160) [0x7f45650869f0]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_yield+0x28e) [0x7f4565093ade]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_ary_each+0x3c) [0x7f4564e2c78c]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x284163) [0x7f4565074163]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x290d13) [0x7f4565080d13]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_exec+0x160) [0x7f45650869f0]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x2a2f4e) [0x7f4565092f4e]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x289f90) [0x7f4565079f90]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_catch_obj+0x2a) [0x7f456507a09a]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x284163) [0x7f4565074163]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x290d13) [0x7f4565080d13]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_exec+0x5ff) [0x7f4565086e8f]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_call0+0xc9) [0x7f456508ae19]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_call_kw+0x68) [0x7f456508b0d8]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x29b8f2) [0x7f456508b8f2]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x29bc15) [0x7f456508bc15]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x284163) [0x7f4565074163]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x290d13) [0x7f4565080d13]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_exec+0x160) [0x7f45650869f0]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_yield+0x28e) [0x7f4565093ade]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_ary_each+0x3c) [0x7f4564e2c78c]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x284163) [0x7f4565074163]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x290d13) [0x7f4565080d13]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_exec+0x160) [0x7f45650869f0]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_call0+0xc9) [0x7f456508ae19]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_call_kw+0x68) [0x7f456508b0d8]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_method_call_with_block_kw+0x70) [0x7f4564fa6200]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x28c7c9) [0x7f456507c7c9]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x28c97e) [0x7f456507c97e]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x290bdc) [0x7f4565080bdc]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(rb_vm_exec+0x160) [0x7f45650869f0]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x251054) [0x7f4565041054]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x253fc1) [0x7f4565043fc1]
Mar 08 13:19:17 lab puma[30181]: /nix/store/h3hya5d25g30704247kjwkj1nar4pvjl-ruby-2.7.2/lib/libruby-2.7.2.so.2.7(0x254758) [0x7f4565044758]
Mar 08 13:19:17 lab puma[30181]: /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libpthread.so.0(0x8e9e) [0x7f4564dbae9e]
Mar 08 13:19:17 lab puma[30181]: /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/libc.so.6(clone+0x3f) [0x7f4564b5d49f]
[...]
`
    </pre>

Commit 86ee8dd8ff48f2da3577077720adf587b72908b8

These are the relevant parts of our configuration:
```
  services.gitlab = {
    extraConfig.omniauth = {
      enabled = true;
      allow_single_sign_on = [ "jwt" ];
      auto_sign_in_with_provider = "jwt";
      block_auto_created_users = false;
      providers = [
        {
          name = "jwt";
          args = {
            secret._secret = ...;
            algorithm = "HS256";
            uid_claim = "email";
            required_claims = ["uid" "name" "email"];
            info_map = {
              nickname = "uid";
              name = "name";
              email = "email";
            };
            auth_url = "/cert-auth/";
            valid_within = 3600;
          };
        }
      ];
    };
  };

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116026
